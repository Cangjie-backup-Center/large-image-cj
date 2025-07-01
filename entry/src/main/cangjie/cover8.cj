/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */

package ohos_app_cangjie_entry

import ohos.state_macro_manage.*
import ohos.prompt_action.PromptAction

@Entry
@Component
class Cover8 {
    @State
    var model: LargeImageModel = LargeImageModel()

    func getData(): LargeImageModel {
        model.setPreviewImageResource(@r(app.media.sanmartino))
        model.setImageResource(@r(app.media.sanmartino))
        model.setPanLimit(PanLimit.PAN_LIMIT_CENTER)
        var listener = CustomOnStateChangedListener(model)
        model.setOnStateChangedListener(listener)
        return model
    }

    func build() {
        Column() {
            Flex(FlexParams(direction: FlexDirection.Column)) {
                LargeImage(model: getData())
            }
        }
    }
}