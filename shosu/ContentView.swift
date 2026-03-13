//
//  ContentView 2.swift
//  shosu
//
//  Created by Shinoka Spel on 2026/3/10.
//


//
//  ContentView.swift
//  shosu
//
//  Created by Shinoka Spel on 2026/2/20.
//

import SwiftUI
import AVFoundation //导入音视频框架

struct ContentView: View {
    @StateObject private var model = ButtonModel() //创建并持有一个ObversableObject 当其中的 @Publish 变量变化时刷新body 并运行init
    let audioService = AudioModule() //创建一个class对象 实例引用 去掉括号为class本身 只能静态引用
//    @State private var processingAudioPlayer: AVAudioPlayer?
//    @State private var finishedAudioPlayer: AVAudioPlayer?
    
    var body: some View { //定义body为类型 View，但是swift要求定义具体的某个view例如zstack 加上some就可以掩盖具体类型 只告诉说是某种view
        ZStack {
            Image("background")
                .resizable()
                .ignoresSafeArea()
                .scaledToFill()
            
                ZStack{
                    RadialGradient(
                        gradient: Gradient(
                            colors: [
                                Color.black.opacity(0.5),
                                Color.black.opacity(0)
                            ]
                        ),
                        center: .center,
                        startRadius: 130,
                        endRadius: 140
                    )
                    .frame(width: 300, height: 300)
                    .mask(RoundedRectangle(cornerRadius: 130))
                    
                    ZStack { //按钮图片
                        Image("buttonImgBg")
                            .resizable()
                            .frame(width: 260, height: 260)
                            
                        Rectangle() //按住进行颜色覆盖
                            .fill(Color(red: 149/255.0,    // 红色分量
                                        green: 57/255.0,   // 绿色分量
                                        blue: 70/255.0,    // 蓝色分量
                                        opacity: 0.8        // 透明度
                                       )
                                    )
                            .frame(width: 260, height: 260)
//                            .clipShape(Circle()) 先裁切后偏移会先裁切成圆形
                            .offset(y:model.colorOffset)
                            .clipShape(Circle()) //先偏移后裁切裁切在布局边界内进行
                        
                        Image("buttonImg")
                            .resizable()
                            .frame(width: 260, height: 260)
//                            .mask(RoundedRectangle(cornerRadius: 130))
                        Image("executedMark")
                            .resizable()
                            .frame(width: 260, height: 260)
                            .opacity(model.executedMarkOpacity)
                           
                    }
                }
                .scaleEffect(model.buttonScale)
                .onAppear { //视图加载完成时触发
                    audioService.prepareAudioPlayer()
                }
            .gesture( //手势 动作
                DragGesture(minimumDistance: 0) //拖动动作 最小拖动0px处罚 即按住就触发
                    .onChanged { _ in
                        withAnimation(.easeInOut(duration: 0.2)){
                            model.buttonScale = 0.92
                        }
                        
                        if !model.pressCompleted {
                            model.startAnimation(to: 0)
                            audioService.processingAudio(isPressing: true)
                        }
                    }
                    .onEnded { _ in
                        withAnimation(.easeInOut(duration: 0.2)){
                            model.buttonScale = 1.0
                        }
                        
                        if !model.pressCompleted {
                            model.startAnimation(to: 260)
                            audioService.processingAudio(isPressing: false)
                        }
                    }

            )
            .simultaneousGesture(
                TapGesture(count: 2)
                    .onEnded{
                        print("tapped twice")
                        if model.pressCompleted {
                            model.executedMarkOpacity = 0.0
                            model.pressCompleted = false
                            
//                            processingAudioPlayer?.currentTime = 0.0
//                            finishedAudioPlayer?.stop()
//                            finishedAudioPlayer?.currentTime = 0.0
                        }
                    }
            )
            Text("offset: \(Int(model.colorOffset))")
                .foregroundColor(.white)
                .offset(y:260)
                .animation(nil, value: model.colorOffset)
                
        }
        
    }

    
//    private func prepareAudioPlayer() { //预加载音频 防止按的时候再加载出现延迟
//        guard let processingSoundURL = Bundle.main.url(
//            forResource: "processing",
//            withExtension: "wav",
//            /*subdirectory: "sounds"*/) //subdirectories可用相对路径，此方法用于真实路径而不是Group
//        else {
//            print("processing.wav was not working.")
//            return //立即结束当前函数执行，因为找不到文件
//        } //guard let ... else {...} 守护语句，处理可选值 尝试赋值给guard let后的变量，失败会执行else 常用于获取某个url
//        guard let finishedSoundURL = Bundle.main.url(
//            forResource: "finished",
//            withExtension: "wav",
//            /*subdirectory: "sounds"*/)
//        else {
//            print("finished.wav was not working.")
//            return
//        }
//        
//        do {
//            processingAudioPlayer = try AVAudioPlayer(contentsOf: processingSoundURL) //try 尝试用url创建AVAudioPlayer对象（实例）
//            processingAudioPlayer?.prepareToPlay() //预加载音频到缓冲区 ? 会让audioPlayer值为nil时不进行操作.prepareToPlay
//            finishedAudioPlayer = try AVAudioPlayer(contentsOf: finishedSoundURL)
//            finishedAudioPlayer?.prepareToPlay()
//        } catch {
//            print("Initialize the audio player unsucessfully for: \(error)")
//        } //do {...} catch {...} do失败了会自动传入一个error到catch中，并执行catch里的语句
//    }
}

#Preview {
    ContentView()
}

