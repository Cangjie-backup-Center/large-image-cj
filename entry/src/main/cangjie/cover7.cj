/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */

package ohos_app_cangjie_entry

import ohos.state_macro_manage.*
import ohos.prompt_action.PromptAction

@Entry
@Component
class Cover7 {
    @State
    var model: LargeImageModel = LargeImageModel()

    func getData(): LargeImageModel {
        model.setPreviewImageResource(@r(app.media.sanmartino))
        model.setImageResource(@r(app.media.layered_image))
        var listener = CustomOnImageEventListener(model)
        model.setOnImageEventListener(listener)
        var listener2 = CustomOnSingleTapListener(model)
        model.setSingleTapListener(listener2)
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