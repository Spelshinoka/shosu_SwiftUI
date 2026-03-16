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
//import AVFoundation //导入音视频框架

struct ContentView: View {
    @StateObject private var model = ButtonModel() //创建并持有一个ObversableObject 当其中的 @Publish 变量变化时刷新body 并运行init @StateObject可以保证对象不会随着view重建而销毁
    let audioService = AudioModule() //创建一个class对象 实例引用 去掉括号为class本身 只能静态引用
    //    model.finishedAudioServie = audioService swift不能保证哪个会先被创建，变量初始化阶段禁止相互引用 做法：放在onAppear
    
    @State private var ifInfoSheet = true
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
                .onAppear { //视图加载完成时触发
                    model.finishedAudioServie = audioService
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
                                model.resetCompletedButton()
                            }
                        }
                )
//                Text("offset: \(Int(model.colorOffset))")
//                    .foregroundColor(.white)
//                    .offset(y:260)
//                    .animation(nil, value: model.colorOffset)
                Text("ifInfoSheet: \(String(ifInfoSheet))")
                        .foregroundColor(.white)
                        .offset(y:-260)
                        .animation(nil, value: model.colorOffset)
                if #available(iOS 26,macOS 26,watchOS 26, *){
                    VStack() {
                        HStack(){
// 不这么写是因为有概率会触发仅仅图标变色但是没有Liquid Glass放大效果
//                            Button{
//                                ifInfoSheet = true
//                            }label: {
//                                Image(systemName: "info.circle")
//                                    .padding(3)
//                                    .foregroundStyle(Color.black)
//                                    .glassEffect(.regular.interactive(), in:Circle())
//                                    .allowsHitTesting(false)
//                                    
//                        }
//                            .frame(width: 14, height: 14)
//                            .contentShape(Circle())
//                            .sheet(isPresented: $ifInfoSheet){ //$ Binding引用 系统可以修改其值
//                                InfoSheet() //bottom sheet
//                                    .padding()
//                                    .presentationDetents([.fraction(0.4), .medium, .large]) //调整高度的集合，.fraction()设置百分比 .height()设置高度
//                                    .presentationBackground(Color.accent)
//                            }
//
                            Image(systemName: "info.circle")
                                .padding(3)
                                .foregroundStyle(Color.black)
                                .glassEffect(.regular.interactive(), in:Circle())
                                .gesture(
                                    DragGesture(minimumDistance: 0)
                                        .onEnded{_ in
                                            Timer.scheduledTimer(withTimeInterval: 0.35, repeats: false){ _ in
                                                ifInfoSheet = true
                                            }
                                        }
                                    
                                )
                                .sheet(isPresented: $ifInfoSheet){ //$ Binding引用 系统可以修改其值
                                    
                                        InfoSheet() //bottom sheet
                                            .padding()
                                            .presentationDetents([.fraction(0.4), .medium, .large]) //调整高度的集合，.fraction()设置百分比 .height()设置高度
                                            .presentationBackground(Color.accent)
                                    
                                }
                            Spacer()
                        }
                    Spacer()
                    }
                .padding(.top, 4)
                .padding(.leading)
                }
            }
        }
        .background(
        Image("background")
            .resizable()
            .ignoresSafeArea()
            .scaledToFill()
        )
        .preferredColorScheme(.light)  //保持状态栏为黑色
//        struct InfoSheet: View {
//            
//        }
    }
}

struct InfoSheet: View {
    var body: some View{
        ZStack(/*alignment: .top*/){
            VStack{
                Image("manosabaLogo")
                    .resizable()
                    .scaledToFit()
                    .padding(.horizontal, 50)
                    .padding(.vertical, 20)
//                    .frame(width:300)
                Spacer()

            }
        }
//        .background()
    }
}

#Preview {
    ContentView()
}

