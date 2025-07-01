/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */

package ohos_app_cangjie_entry

import ohos.state_macro_manage.*

@Entry
@Component
class Cover2 {
    @State
    var model: LargeImageModel = LargeImageModel()
    var swiperController: SwiperController = SwiperController()
    @State
    var index: UInt32 = 0
    @State
    var rotateValue: Float32 = 0.0

    func getData(): LargeImageModel {
        let cfg1 = Config.ALPHA_8
        let cfg2 = Config.RGB_565
        let cfg3 = Config.ARGB_8888
        let cfg4 = Config.RGBA_F16
        let cfg5 = Config.HARDWARE
        if (cfg1 == Config.ALPHA_8) {
        	cfg1.toString()
        }
        if (cfg2 == Config.RGB_565) {
        	cfg2.toString()
        }
        if (cfg3 == Config.ARGB_8888) {
        	cfg3.toString()
        }
        if (cfg4 == Config.RGBA_F16) {
        	cfg4.toString()
        }
        if (cfg5 == Config.HARDWARE) {
        	cfg5.toString()
        }
        if (cfg1 != Config.HARDWARE) {
        	cfg5.toString()
        }
        model.setImageResource(@r(app.media.tiger))
        model.setMaxScale(2.0)
        model.isPanEnabled()
        model.isZoomEnabled()
        model.getOrientation()
        model.getMaxScale()
        model.getMinScale()
        model.getPreferredBitmapConfig()
        let event = CustomOnImageEventListener(model)
        model.setOnImageEventListener(event)
        return model
    }

    func build() {
        Stack(Alignment.Bottom) {
            if (index == 0) {
                LargeImage(model: getData())
            }
            if (index == 1) {
                LargeImage(model: getData())
            }
            Column(5) {
                Swiper(swiperController) {
                    Row(5) {
                        Text(
                            "This image is 7,800 x 6,240 pixels. On most devices it will be subsampled, and higher quality tiles are loaded as you zoom in."
                        )
                            .width(100.percent)
                            .height(60)
                            .layoutWeight(1)
                            .fontColor(0xffffff)
                            .textAlign(TextAlign.Center)
                            .fontSize(16)
                        Image(@r(app.media.next))
                            .width(30)
                            .height(30)
                            .margin(top: 6, left: 10)
                            .onClick({
                                event => swiperController.showNext()
                            }).id("showNext")
                    }
                        .width(100.percent)
                        .height(60)
                        .backgroundColor(0x3d3d3d)
                    Row(5) {
                        Image(@r(app.media.previous))
                            .width(30)
                            .height(30)
                            .margin(top: 6)
                            .onClick({
                                event => swiperController.showPrevious()
                            })
                        Text(
                            "This image has been rotated 90 degrees. Tap the button to rotate it. EXIF rotation is supported for external files."
                        )
                            .width(100.percent)
                            .height(60)
                            .layoutWeight(1)
                            .fontColor(0xffffff)
                            .textAlign(TextAlign.Center)
                            .fontSize(16)
                        Image(@r(app.media.rotate))
                            .width(30)
                            .height(30)
                            .margin(top: 6, left: 10, right: 20)
                            .onClick(
                                {
                                    event =>
                                    rotateValue += 90.0
                                    model.setOrientation(rotateValue)
                                }
                            )
                            .id("rotate")
                    }
                        .width(100.percent)
                        .height(60)
                        .backgroundColor(0x3d3d3d)
                }
                    .index(index)
                    .autoPlay(false)
                    .indicator(false)
                    .loop(false)
                    .duration(50)
                    .vertical(false)
                    .itemSpace(0)
                    .onChange(
                        {
                            index =>
                            if (index == 1) {
                                model = LargeImageModel()
                                model.setImageResource(@r(app.media.swissroad))
                                this.index = 1
                            }
                            if (index == 0) {
                                model = LargeImageModel()
                                model.setImageResource(@r(app.media.tiger))
                                this.index = 0
                            }
                        }
                    )
            }
                .height(60)
                .backgroundColor(0x3d3d3d)
                .align(Alignment.Bottom)
        }
    }
}
