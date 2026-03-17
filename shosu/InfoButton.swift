//
//  InfoSheet.swift
//  shosu
//
//  Created by Shinoka Spel on 2026/3/17.
//
import SwiftUI

struct InfoSheet: View {
//    var noInfoButton: Bool = ButtonModel().dontShowInfoButton
    @Binding var noInfoButton: Bool //struct 传参：定义变量就可以了 @Binding 传父View的绑定 可以同步修改
    var body: some View{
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
                .padding(.top, 8)

            }
            .foregroundStyle(Color.white)
        }
//        .preferredColorScheme(.dark)
//        .background()
    }
}
