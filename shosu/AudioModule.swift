//
//  AudioModule.swift
//  shosu
//
//  Created by Shinoka Spel on 2026/3/13.
//
//import SwiftUI
//import Foundation //提供时间 文件 URL 资源 数据 JSON 定时器 字符串处理
import AVFoundation //引用类型

class AudioModule { //不能使用struct 因为sturct用于不能改变自身的情况
    /*private*/ var processingAudioPlayer: AVAudioPlayer?
    /*private*/ var finishedAudioPlayer: AVAudioPlayer?
    private var pressing = false
    
//    static let globalAuidoServie = AudioModule() 可以这么写就不用view传参给buttonmodel了 一旦AudioModule被创建一次static不会被释放
//    调用直接使用AudioModule.globalAudioService.xxxfunc
    init() {
        prepareAudioPlayer()
    }
    
    func prepareAudioPlayer() { //预加载音频 防止按的时候再加载出现延迟
        guard let processingSoundURL = Bundle.main.url(
            forResource: "processing",
            withExtension: "wav",
            /*subdirectory: "sounds"*/) //subdirectories可用相对路径，此方法用于真实路径而不是Group
        else {
            print("processing.wav was not working.")
            return //立即结束当前函数执行，因为找不到文件
        } //guard let ... else {...} 守护语句，处理可选值 尝试赋值给guard let后的变量，失败会执行else 常用于获取某个url
        guard let finishedSoundURL = Bundle.main.url(
            forResource: "finished",
            withExtension: "wav",
            /*subdirectory: "sounds"*/)
        else {
            print("finished.wav was not working.")
            return
        }
        
        do {
            processingAudioPlayer = try AVAudioPlayer(contentsOf: processingSoundURL) //try 尝试用url创建AVAudioPlayer对象（实例）
            processingAudioPlayer?.prepareToPlay() //预加载音频到缓冲区 ? 会让audioPlayer值为nil时不进行操作.prepareToPlay
            finishedAudioPlayer = try AVAudioPlayer(contentsOf: finishedSoundURL)
            finishedAudioPlayer?.prepareToPlay()
        } catch {
            print("Initialize the audio player unsucessfully for: \(error)")
        } //do {...} catch {...} do失败了会自动传入一个error到catch中，并执行catch里的语句
    }
    
    func processingAudio(isPressing: Bool) {
        if isPressing == pressing{return}
        pressing = isPressing
        if pressing {
            processingAudioPlayer?.currentTime = 0
            processingAudioPlayer?.play()
        }else if !pressing{
            interruptProAud()
        }
    }
    
    func interruptProAud() {
        processingAudioPlayer?.stop()
        processingAudioPlayer?.currentTime = 0
    }
    
    func finishedAudio() {
        finishedAudioPlayer?.currentTime = 0
        finishedAudioPlayer?.play()
        print("finished audio played")
    }
}

