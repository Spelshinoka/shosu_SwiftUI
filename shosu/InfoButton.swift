//
//  InfoSheet.swift
//  shosu
//
//  Created by Shinoka Spel on 2026/3/17.
//
import SwiftUI

struct InfoButton: View {
    @Binding var ifSheet: Bool
    @Binding var ifInfoBoolFromModel: Bool
    @Binding var infoButtonOpacity: Double
    var body: some View {
        if #available(iOS 26,macOS 26,watchOS 26, *){
            Image(systemName: "info.circle")
                .padding(4)
                .foregroundStyle(Color.black)
                .glassEffect(.clear.interactive(), in:Circle())
                .frame(width: 22,height: 22)
                .contentShape(Circle())
                .opacity(infoButtonOpacity)
                .gesture(
                    DragGesture(minimumDistance: 0)
                        .onEnded{_ in
                            Timer.scheduledTimer(withTimeInterval: 0.35, repeats: false){ _ in
                                ifSheet = true
                            }
                        }
                    
                )
                .sheet(isPresented: $ifSheet){ //$ Binding引用 系统可以修改其值
                    
                    InfoSheet(noInfoButton: $ifInfoBoolFromModel) //bottom sheet
                        .foregroundStyle(Color.white)
                        .padding()
                        .presentationDetents([.fraction(0.7)]) //调整高度的集合，.fraction()设置百分比 .height()设置高度
                        .presentationBackground(Color.accent)
                }
        }else{
                Image(systemName: "info.circle")
                    .padding(4)
                    .foregroundStyle(Color.black)
                //                .glassEffect(.clear.interactive(), in:Circle())
                //                    .background(.ultraThinMaterial.opacity(0.4))
                //                    .clipShape(Circle())
                    .frame(width: 22,height: 22)
                    .contentShape(Circle())
                    .opacity(infoButtonOpacity)
                    .gesture(
                        DragGesture(minimumDistance: 0)
                            .onChanged{_ in
                                if infoButtonOpacity == 1 {
                                    withAnimation(.easeInOut(duration: 0.3)){
                                        infoButtonOpacity = 0.5
                                    }
                                }
                            }
                            .onEnded{_ in
                                if infoButtonOpacity == 1 {
                                    withAnimation(.easeInOut(duration: 0.3)){
                                        infoButtonOpacity = 0.5
                                    }
                                }
                                    Timer.scheduledTimer(withTimeInterval: 0.35, repeats: false){ _ in
                                        ifSheet = true
                                    
                                }
                            }
                    )
                    .sheet(isPresented: $ifSheet){ //$ Binding引用 系统可以修改其值
                        
                        if #available(iOS 16.4, macOS 13.4, watchOS 16.4, *){
                            InfoSheet(noInfoButton: $ifInfoBoolFromModel) //bottom sheet
                                .foregroundStyle(Color.white)
                                .padding()
                                .presentationDetents([.fraction(0.62)]) //调整高度的集合，.fraction()设置百分比 .height()设置高度
                                .presentationBackground(Color.accent)
                        }else{
                            InfoSheet(noInfoButton: $ifInfoBoolFromModel) //bottom sheet
                                .foregroundStyle(Color.black)
                                .padding()
                        }
            }
            
        }
    }
    
    struct InfoSheet: View {
        //    var noInfoButton: Bool = ButtonModel().dontShowInfoButton
        @Binding var noInfoButton: Bool //struct 传参：定义变量就可以了 @Binding 传父View的绑定 可以同步修改
        var body: some View {
            ZStack(/*alignment: .top*/){
                VStack{
                    Text("About")
                        .font(.system(size: 20,weight: .semibold))
                    //                    .font(.title)
                    //                    .fontWeight(.medium)
                    
                        .padding(12)
                    Image("manosabaLogo")
                        .resizable()
                        .scaledToFit()
                        .frame(height:100)
                    //                    .padding(.horizontal, 50)
                        .fixedSize(horizontal: false, vertical: false) //禁止sheet大小变化影响size
                    //                    .padding(.vertical, 10)
                    Text("sheetInfo")
                    //                    .lineLimit(nil)
                        .font(.system(size: 14))
                        .padding()
                        .lineLimit(4)
                        .fixedSize(horizontal: false, vertical: false) //禁止sheet大小变化影响size
                    
                    
                    //                Spacer()
                    //                ZStack{
                    //                    Rectangle()
                    //                        .fill(Color(red: 149/255.0,    // 红色分量
                    //                                    green: 47/255.0,   // 绿色分量
                    //                                    blue: 60/255.0,    // 蓝色分量
                    //                                    opacity: 1   )
                    //                        )
                    //                        .cornerRadius()
                    Toggle("不再显示信息按钮",isOn: $noInfoButton)
                        .padding(.horizontal)
                    //                    .fixedSize(horizontal: false, vertical: true)
                    //                }
                    //                .padding(.horizontal)
                    Text("即使信息按钮不再显示，你仍然可以按到。")
                        .font(.system(size:12))
                        .opacity(0.8)
                        .padding(.horizontal)
                        .frame(maxWidth:.infinity, alignment: .leading)
                    Spacer()
                    VStack(alignment: .leading){
                        Text("shosu")
                            .fontWeight(.semibold)
                        Text("**Ver 1.0**")
                        //                        .fontWeight(.semibold)
                        //                    .padding(.leading)
                        HStack{
                            Text("Software Created by")
                            Link("**GBXIN**", destination: URL(string: "https://space.bilibili.com/294080110")!)
                        }
                        HStack{
                            Text("Rewritten in SwiftUI by")
                            Link("**Shinoka Spel**", destination: URL(string: "https://space.bilibili.com/102649033")!) //!强制解包
                        }
                    }
                    .font(.system(size: 14))
                    .frame(maxWidth:.infinity, alignment: .leading)
                    .padding(.horizontal)
                    .padding(.bottom, 10)
                    
                }
//                .foregroundStyle(Color.white)
            }
            //        .preferredColorScheme(.dark)
            //        .background()
        }
    }
}
