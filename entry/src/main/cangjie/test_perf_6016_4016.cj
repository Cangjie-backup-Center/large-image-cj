/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */

package ohos_app_cangjie_entry

import ohos.state_macro_manage.*
import largeImage.*
internal import ohos.system_date_time.SystemDateTime
internal import ohos.hilog.Hilog

@Entry
@Component
class TestPerf_6016_4016 {
    @State
    var model: LargeImageModel = LargeImageModel()
    var hasLogged: Bool = false

    func getData(): LargeImageModel {
        let start = SystemDateTime.getTime(isNano: true)
        model.setImageResource(@r(app.media.a6016_4016))
//        model.setOrientation(45.0)
        let end = SystemDateTime.getTime(isNano: true)
        if (!hasLogged) {
            Hilog.error(0x01, "largeimage_perf", "数据设置耗时: ${end - start} ns")
            hasLogged = true
            Hilog.error(0x01, "largeimage_perf", "图片渲染开始时间: ${end} ns")
        }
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