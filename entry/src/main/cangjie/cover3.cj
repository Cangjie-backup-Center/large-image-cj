/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */

package ohos_app_cangjie_entry

import ohos.state_macro_manage.*
import ohos.prompt_action.PromptAction

@Entry
@Component
class Cover3 {
    @State
    var model: LargeImageModel = LargeImageModel()
    @State
    var model2: LargeImageModel = LargeImageModel()
    @State
    var model3: LargeImageModel = LargeImageModel()
    @State
    var model4: LargeImageModel = LargeImageModel()
    @State
    var model5: LargeImageModel = LargeImageModel()

    func getData(): LargeImageModel {
        model.setPreviewImageResource(@r(app.media.sanmartino))
        model.setImageResource(@r(app.media.swissroad))
        var listener = CustomOnImageEventListener(model)
        model.setOnImageEventListener(listener)
        return model
    }

    func getData2(): LargeImageModel {
        model2.setImageResource(@r(app.media.swissroad))
        model2.setZoomEnabled(false)
        model2.canScroll()
        model2.isReady()
        let onDoubleTapListener: CustomOnDoubleTapListener = CustomOnDoubleTapListener(model)
        model2.setDoubleTapListener(onDoubleTapListener)
        return model2
    }

    func getData3(): LargeImageModel {
        model3.setPreviewImageStr("https://img.keaitupian.cn/newupload/08/1628502171175140.jpg")
        model3.setImageURI("https://img.keaitupian.cn/newupload/08/1628502171175140.jpg")
        var listener = CustomOnImageEventListener(model3)
        model3.setOnImageEventListener(listener)
        return model3
    }

    func getData4(): LargeImageModel {
        model4.setPreviewImageStr("https://img.keaitupian.cn/newupload/08/1628502171175140.jpg")
        model4.setImageURI("https://img.keaitupian.cn/newupload/08/16285021711.jpg")
        var listener = CustomOnImageEventListener(model4)
        model4.setOnImageEventListener(listener)
        return model4
    }

    func getData5(): LargeImageModel {
        model5.setImageResource(@r(app.media.layered_image))
        var listener = CustomOnImageEventListener(model5)
        model5.setOnImageEventListener(listener)
        return model5
    }

    func build() {
        Column() {
            Flex(FlexParams(direction: FlexDirection.Column)) {
                LargeImage(model: getData())
                LargeImage(model: getData2())
                LargeImage(model: getData3())
                LargeImage(model: getData4())
                LargeImage(model: getData5())
            }
        }
    }
}

public class CustomOnDoubleTapListener2 <: OnDoubleTapListener {
    var model: LargeImageModel = LargeImageModel()

    init(model: LargeImageModel) {
        this.model = model
    }

    public func onDoubleTap(event: GestureEvent): Unit {
        let fingerInfo: ArrayList<FingerInfo> = event.fingerList
        if (fingerInfo.size > 0) {
            PromptAction.showToast(
                message: "Double tap ${model.viewToSourceX(Float32(fingerInfo[0].globalX))}, ${model.viewToSourceY(Float32(fingerInfo[0].globalY))}",
                duration: 1000
            )
        }
    }
}