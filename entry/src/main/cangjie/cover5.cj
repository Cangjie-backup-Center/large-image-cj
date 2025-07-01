/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */

package ohos_app_cangjie_entry

import ohos.state_macro_manage.*
import ohos.prompt_action.PromptAction

@Entry
@Component
class Cover5 {
    @State
    var model2: LargeImageModel = LargeImageModel()

    func getData2(): LargeImageModel {
        model2.setImageResource(@r(app.media.swissroad))
        model2.setMaximumDpi(11.0)
        model2.setPanLimit(PanLimit.PAN_LIMIT_INSIDE)
        model2.setDoubleScale(200.0, 200.0)
        model2.setScale(0.5)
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