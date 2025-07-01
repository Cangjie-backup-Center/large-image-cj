/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */

package ohos_app_cangjie_entry

import ohos.state_macro_manage.*
import ohos.prompt_action.PromptAction

@Entry
@Component
class Cover4 {
    @State
    var model2: LargeImageModel = LargeImageModel()

    func getData2(): LargeImageModel {
        model2.setImageResource(@r(app.media.swissroad))
        model2.setQuickScaleEnabled(true)
        model2.setPanLimit(PanLimit.PAN_LIMIT_OUTSIDE)
        model2.setDoubleScale(200.0, 200.0)
        let onLongPressListener: CustomOnLongPressListener3 = CustomOnLongPressListener3(model2)
        model2.setLongPressListener(onLongPressListener)
        return model2
    }

    func build() {
        Column() {
            Flex(FlexParams(direction: FlexDirection.Column)) {
                LargeImage(model: getData2())
            }
        }
    }
}

public class CustomOnLongPressListener3 <: OnLongPressListener {
    var model: LargeImageModel = LargeImageModel()

    init(model: LargeImageModel) {
        this.model = model
    }

    public func onLongPress(event: GestureEvent): Unit {
        let fingerInfo: ArrayList<FingerInfo> = event.fingerList
        if (fingerInfo.size > 0) {
            PromptAction.showToast(
                message: "Long press ${model.viewToSourceX(Float32(fingerInfo[0].globalX))}, ${model.viewToSourceY(Float32(fingerInfo[0].globalY))}",
                duration: 2000
            )
        }
    }
}