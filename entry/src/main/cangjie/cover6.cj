/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */

package ohos_app_cangjie_entry

import ohos.state_macro_manage.*
import ohos.prompt_action.PromptAction

@Entry
@Component
class Cover6 {
    @State
    var model2: LargeImageModel = LargeImageModel()

    func getData2(): LargeImageModel {
        model2.setImageResource(@r(app.media.layered_image))
        model2.setImageResource(@r(app.media.layered_image))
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