//
//  ButtonModel.swift
//  shosu
//
//  Created by Shinoka Spel on 2026/3/12.
//
import SwiftUI
import Combine //响应式数据流 ObservableObject属于其中
//import AVFoundation
//按照标准一般UI写在contentview 动画等处理在observableobjct中处理 数据模型对象 可以被UI观察的对象
class ButtonModel: ObservableObject {
    @Published var colorOffset: Double = 260 //@Published var发生变化时给予UI标记提醒刷新UI
    @Published var executedMarkOpacity = 0.0 
    @Published var pressCompleted = false
    @Published var buttonScale = 1.0
    @Published var infoButtonOpacity = 1.0
    
    let completeTime: Double = 6
    
    private var displaylink: CADisplayLink?
    
    private var startOffset: Double = 260
    private var targetOffset: Double = 260
    private var animationDurationNeeded: Double = 0
    private var animationStartTime: TimeInterval?
    
    @AppStorage("dontShowInfoButton") var dontShowInfoButton = false;
    
    var finishedAudioServie: AudioModule? //需要从View传入音频模型 否则在CADisplayLink里直接调用，ButtonModel会不断重构 导致其中二次创建的AudioModule也会被不断重建 那么就播放器会被不断释放 出现在了onAppear
    private var finishedAudioCount = false
    
    init() { //对象创建时执行的函数
        startDisplayLink()
    }
    private func startDisplayLink() {
        displaylink = CADisplayLink(target: self, selector: #selector(refreshFrame))
        //CADisplayLink 屏幕每刷新一次就会触发一次方法
        //初始化参数 traget 调用某个对象的方法 self 当前对象 selector objectivec的函数指针机制 表示被调用方法的名字
        //#selector() 表示对某个函数的引用 类似于函数地址传递 因此refreshFrame不能带有() 因为并非直接执行
        //由于selector属于objectivec机制 所以函数需要标记 @objc
        displaylink?.add(to: .main, forMode: .common)
        //to: .main 加入主线程RunLoop UI必须在主线程更新  forMode: .common 在常见模式运行 滑动滚动动画 displaylink依然工作
    }
    
    @objc func refreshFrame() {
        withAnimation(.easeInOut(duration: 0.5)){
            if dontShowInfoButton {
                infoButtonOpacity = 0.01
            }else if !dontShowInfoButton {
                infoButtonOpacity = 1
            }
        }
        if animationDurationNeeded <= 0 {return}
        guard let startTime = animationStartTime
        else {return}
        
        guard let now = displaylink?.timestamp else {return}
        let pressElapsed = now - startTime
        //每次按下 剩余未做完到target的时间中 每秒刷新到在此时间中已完成的进度 即剩余进度中的已按进度
        let completedProgressOfRemainingDuration = max(min(pressElapsed / animationDurationNeeded, 1),0)
        var value: Double = 0
        if (targetOffset == 260){
            value = startOffset + (targetOffset - startOffset) * completedProgressOfRemainingDuration * 10
        }else{
            value = startOffset + (targetOffset - startOffset) * completedProgressOfRemainingDuration
        }
        colorOffset = max(min(value, 260),0)

        // 当动画达成时，将动画时间重置，避免频繁重启动画导致卡住
        if completedProgressOfRemainingDuration >= 1 {
            animationDurationNeeded = 0
        }

        if (colorOffset <= 0 && !pressCompleted) {
            pressCompleted = true
            executedMarkOpacity = 1
            finishedAudioServie?.interruptProAud()
            HapticModule.globalHapSer.interruptProHap()
            if !finishedAudioCount {
                finishedAudioServie?.finishedAudio()
                HapticModule.globalHapSer.finHapic()
                finishedAudioCount = true
            }
        }
    }
    
    //计算变量 设定每次动画的目标值
    func startAnimation(to target: Double) { //to为外部调用这个函数时的参数 外部调用时写作(to:xx)
        // 如果正在朝同一个目标运动，则无需重复启动动画 否则会在每次拖动按钮时进行重新计算，offset会卡住
        if (target == targetOffset && animationDurationNeeded > 0) {
            return
        }

        let distance = abs(target - colorOffset)
        guard distance > 0 else { return }

        startOffset = colorOffset //获取按下按钮时的offset作为初始offset
        targetOffset = target //target为260或0

        //动画需要的时间为 当前进度与目标的差 / 260 （剩余进度）* 总时间
        animationDurationNeeded = (distance / 260) * completeTime
        animationStartTime = displaylink?.timestamp
    }
    
    func resetCompletedButton() {
        executedMarkOpacity = 0.0
        pressCompleted = false
        HapticModule.globalHapSer.interruptFinHap()
        finishedAudioCount = false
    }
}
//启动ContentView > 创建并存储ObservableObject > 初始化offset变量为260，init默认启动CADisplayLink
//按下按钮时 传入目标offset参数 > 计算目标与按下按钮时offset的值的绝对值，记为offset剩余距离 > offset剩余距离 / 总偏移量 = 到目标offset剩余的总比例 > 剩余总比例 * 总完成时间 = 完成剩余offset需要的时间 > 创建一个按下按钮时的时间
// 在每帧刷新的函数中： 判断是否有offset剩余距离，如果没有则直接return > 每帧刷新的now时间 - 按下按钮的时间 可得到 每帧刷新的已按下按钮的时间 > 按住按钮的时间 / 按下按钮时完成剩余offset需要的时间 = 每帧刷新的 按下按钮变化的offset占 一开始按下按钮时到目标offset的剩余offset中 的比例 > 这个比例 *（目标offset - 初始offset）= 每帧刷新 此时距离按下按钮时的offset应当增加的值（含减offset）（此时应当距离开始offset该变得值） > 用初始offset相加此值得到此时的offset > 由于是ObservableObject中Published的变量 offset每变化 告诉UI刷新
// 当按下按钮变化的offset占 一开始按下按钮时到目标offset的剩余offset中 的比例 = 1 （completedProgressOfRemainingDuration） （即此次offset偏移到了目的offset）时重置剩余offset所需要的时间为0 说明动画不需要时间再跑了
// 由于每次按住拖动按钮都会重新设定一次目的offset并且刷新一系列 剩余offset时间、按钮按下时间等，offset会被卡住，因此在执行startAnimation一开始就判断target实际有没有变 因为每次按住拖动虽然都会触发一次刷新但是目标还是和以前一样的 并判断是不是动画未完成 如果都是那么直接退出这个函数不再执行
