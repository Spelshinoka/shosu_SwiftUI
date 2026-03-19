//
//  HapticModule.swift
//  shosu
//
//  Created by Shinoka Spel on 2026/3/18.
//

import CoreHaptics

class HapticModule {
//    guard CHHapticEngine.capabilitiesForHardware().supportsHaptics else { return }
    static let globalHapSer = HapticModule()
    
//    private var hapPlayer: CHHapticEngine?
    private var hapEngine: CHHapticEngine?
    
    private var proAhapPlayer: CHHapticPatternPlayer?
    private var finAhapPlayer: CHHapticPatternPlayer?
    
    private var pressing = false
    init() {
        guard CHHapticEngine.capabilitiesForHardware().supportsHaptics else { return }
        prepareHapEngine()
    }
    
    private func prepareHapEngine() {
        if #available(iOS 16.0, watchOS 16.0, *){
            do{
                hapEngine = try CHHapticEngine()
                
                hapEngine?.resetHandler = { [weak self] in  //如果有其他系统事件发生，engine重启 会调用resethandler
                    //闭包会被长期持有并且使用了self需要使用weak self 弱引用，不增加引用计数
                    // hapengine持有module resethandler持有闭包 闭包持有self（module）循环引用，内存爆炸
                    //闭包会传入需要的变量 weak self in 意为引用的self是弱引用类型
                    do {
                        try self?.hapEngine?.start()
                    } catch {
                        print("Failed to restart engine.")
                    }
                }
                
                try hapEngine?.start() //启动 Haptic Engine
                
                guard let proAhapURL = Bundle.main.url(forResource: "processing_combined", withExtension: "ahap")
                else{
                    print("procesing_combined.ahap was not working.")
                    return
                }
                
                guard let finAhapURL = Bundle.main.url(forResource: "finished_combined", withExtension: "ahap")
                else{
                    print("procesing_combined.ahap was not working.")
                    return
                }
                
                let proAhapPattern = try CHHapticPattern(contentsOf: proAhapURL)
                let finAhapPattern = try CHHapticPattern(contentsOf: finAhapURL)
                
                proAhapPlayer = try hapEngine?.makePlayer(with: proAhapPattern)
                finAhapPlayer = try hapEngine?.makePlayer(with: finAhapPattern)
                
            }catch{
                print("Failed to initialize the Haptic Engine for \(error).")
            }
        }else{
            return
        }
    }
    
    func proHaptic(isPressing: Bool) {
        if isPressing == pressing { return }
        pressing = isPressing
        
        if pressing {
            do {
                try proAhapPlayer?.start(atTime: 0.0)
            } catch {
                print("Failed to play processing Haptic File.")
            }
        } else {
            interruptProHap()
        }
    }
    
    func interruptProHap() {
        do{
            try proAhapPlayer?.stop(atTime: 0.0)
        }catch{
            print("Failed to interrupt processing Haptic File.")
        }
    }
    
    func finHapic() {
        do {
            try finAhapPlayer?.start(atTime: 0.0)
        } catch {
            print("Failed to play finished Haptic File.")
        }
    }
    
    func interruptFinHap() {
        do {
            try finAhapPlayer?.stop(atTime: 0.0)
        } catch {
            print("Failed to interrupt finished Haptic File.")
        }
    }
    
    func restartHapEngine() {
        do {
            try hapEngine?.start()
        } catch {
            print("Failed to restart engine.")
        }
    }
}
