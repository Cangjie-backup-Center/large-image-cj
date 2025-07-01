/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */

package ohos_app_cangjie_entry

import ohos.state_macro_manage.*
import ohos.prompt_action.PromptAction

@Entry
@Component
class Cover10 {
    @State
    var model: LargeImageModel = LargeImageModel()

    func getData(): LargeImageModel {
        model.setImageResource(@r(app.media.tiger))
        model.setQuickScaleEnabled(true)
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