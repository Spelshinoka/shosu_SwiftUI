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
//import CoreHaptics
//import AVFoundation //导入音视频框架

struct ContentView: View {
    @StateObject private var model = ButtonModel() //创建并持有一个ObversableObject 当其中的 @Publish 变量变化时刷新body 并运行init @StateObject可以保证对象不会随着view重建而销毁
    let audioService = AudioModule() //创建一个class对象 实例引用 去掉括号为class本身 只能静态引用
    //    model.finishedAudioServie = audioService swift不能保证哪个会先被创建，变量初始化阶段禁止相互引用 做法：放在onAppear
    //    @State private var dontShowInfoButton: Bool = false
//    let hapticService = HapticManager()
    @State private var ifInfoSheet = false
    
    @AppStorage("hasLaunchedBefore") private var hasLaunchedBefore = false
    @State private var showAlert = false
    //    let infoButton = InfoButton()
    
    @Environment(\.scenePhase) private var scenePhase    //(\.) keypath关键路径 访问某个属性 监听是否前台 看view.onChange
    init() {
        _ = HapticModule.globalHapSer
    }
    var body: some View { //定义body为类型 View，但是swift要求定义具体的某个view例如zstack 加上some就可以掩盖具体类型 只告诉说是某种view
        ZStack {
            ZStack{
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
                    //                    .contentShape(Circle())
                    ZStack { //按钮图片
                        Image("buttonImgBg")
                            .resizable()
                            .frame(width: 260, height: 260)
                        //                            .contentShape(Circle())
                        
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
                            .allowsHitTesting(false) //禁止触摸
                        
                        Image("buttonImg")
                            .resizable()
                            .frame(width: 260, height: 260)
                        //                            .contentShape(Circle())
                        //                            .mask(RoundedRectangle(cornerRadius: 130))
                        Image("executedMark")
                            .resizable()
                            .frame(width: 260, height: 260)
                            .opacity(model.executedMarkOpacity)
                        //                            .contentShape(Circle())
                        
                    }
                }
                .contentShape(Circle()) //触摸区域不再是正方形
                .scaleEffect(model.buttonScale)
                .gesture( //手势 动作
                    DragGesture(minimumDistance: 0) //拖动动作 最小拖动0px处罚 即按住就触发
                        .onChanged { _ in
                            withAnimation(.easeInOut(duration: 0.2)){
                                model.buttonScale = 0.92
                            }
                            
                            if !model.pressCompleted {
                                model.startAnimation(to: 0)
                                audioService.processingAudio(isPressing: true)
                                HapticModule.globalHapSer.proHaptic(isPressing: true)
                            }
                        }
                        .onEnded { _ in
                            withAnimation(.easeInOut(duration: 0.2)){
                                model.buttonScale = 1.0
                            }
                            
                            if !model.pressCompleted {
                                model.startAnimation(to: 260)
                                audioService.processingAudio(isPressing: false)
                                HapticModule.globalHapSer.proHaptic(isPressing: false)
                            }
                        }
                    
                )
                .simultaneousGesture(
                    TapGesture(count: 2)
                        .onEnded{
                            print("tapped twice")
                            if model.pressCompleted {
                                model.resetCompletedButton()
                            }
                        }
                )
//                Text("offset: \(Int(model.colorOffset))")
//                    .foregroundColor(.white)
//                    .offset(y:260)
//                    .animation(nil, value: model.colorOffset)
//                Text("dontShowInfoButton: \(String(model.dontShowInfoButton))")
//                    .foregroundColor(.white)
//                    .offset(y:-260)
//                    .animation(nil, value: model.colorOffset)
                
                VStack() {
                    HStack(){
                        InfoButton(ifSheet: $ifInfoSheet, ifInfoBoolFromModel: $model.dontShowInfoButton, infoButtonOpacity: $model.infoButtonOpacity)
                        Spacer()
                    }
                    Spacer()
                }
                .padding(.top, 4)
                .padding(.leading)
            }
        }
        .background(
            Image("background")
                .resizable()
                .ignoresSafeArea()
                .scaledToFill()
        )
        .preferredColorScheme(.light)  //保持状态栏为黑色
        .onAppear {//视图加载完成时触发
            
            model.finishedAudioServie = audioService
            if !hasLaunchedBefore {
                showAlert = true
                hasLaunchedBefore = true
            }
            
        }
        .alert("来自艾玛的提示", isPresented: $showAlert) {
            Button("是...", role: .cancel){}
        }message: {
            Text("双击按钮可以重置状态...")
        }
        .onChange(of: scenePhase){ phase in
            if phase == .active {
                HapticModule.globalHapSer.restartHapEngine()
            }
        } //监听到前后台状态（scenePhase）变化 传入闭包内phase  如果是前台时重启
    }
}
    
#Preview {
    ContentView()
        .environment(\.locale, .init(identifier: "en"))
}

