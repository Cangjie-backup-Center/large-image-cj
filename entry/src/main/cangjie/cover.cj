/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */

package ohos_app_cangjie_entry

import ohos.state_macro_manage.*

@Entry
@Component
class LCover {
    @State
    var model01: LargeImageModel = LargeImageModel()
    @State
    var model02: LargeImageModel = LargeImageModel()
    @State
    var model03: LargeImageModel = LargeImageModel()
    @State
    var model04: LargeImageModel = LargeImageModel()

    protected override func aboutToAppear(): Unit {
        this.model01.setImageURI("https://img.keaitupian.cn/newupload/08/1628502171175140.jpg")
        this.model01.setZoomEnabled(true)
        this.model01.setPanEnabled(true)
        this.model01.setMaxScale(200.0)
        this.model01.setOrientation(90.0)
        var listener = CustomOnSingleTapListener(model01)
        this.model01.setSingleTapListener(listener)
        this.model01.setQuickScaleEnabled(true)
        this.model01.setTileBackgroundColor(Color(0xFFF0F5FF))
        this.model01.setPreferredBitmapConfig(Config.ALPHA_8)
        this.model01.setDoubleTapZoomDuration(Int32.Min)
        this.model02.setImageResource(@r(app.media.tiger))
        this.model02.setZoomEnabled(false)
        this.model02.setPanEnabled(false)
        this.model02.setMaxScale(500.0)
        this.model02.setOrientation(135.0)
        this.model02.setQuickScaleEnabled(false)
        this.model02.setTileBackgroundColor(Color(0xFFFFFFF))
        var listener2 = CustomOnLongPressListener(model02)
        this.model02.setLongPressListener(listener2)
        this.model02.setDoubleTapZoomScale(10000.0)
        var listener3 = CustomOnDoubleTapListener(model03)
        this.model03.setDoubleTapListener(listener3)
        this.model03.setImageResource(@r(app.media.sanmartino))
        this.model03.setScale(0.5)
        var listener5 = CustomOnImageEventListener(model03)
        this.model03.setOnImageEventListener(listener5)
        this.model03.setDoubleScale(200.0, 200.0)
        this.model03.setDoubleScale(200.0, 200.0)
        this.model03.setMaximumDpi(2.0)
        this.model03.setDoubleZoom(true)
        this.model04.setImageResource(@r(app.media.swissroad))
        this.model04.setScale(1.0)
        this.model04.setMaxScale(10000.0)
        var listener4 = CustomOnStateChangedListener(model04)
        this.model04.setOnStateChangedListener(listener4)
        this.model04.setOffset(2.0, 5.0)
        this.model04.resetScaleAndCenter()
        this.model04.setMinimumDpi(0.0)
        this.model04.setPanLimit(PanLimit.PAN_LIMIT_INSIDE)
        this.model04.getCenterX()
        this.model04.getCenterY()
        let imgState = this.model04.getState()
        imgState.getScale()
        imgState.getCenterX()
        imgState.getCenterY()
        imgState.getOrientation()
    }

    func build() {
        Column() {
            Flex(FlexParams(direction: FlexDirection.Column)) {
                Text("this.model01.getLoadedImageWidth()=${this.model01.getLoadedImageWidth()}")
                LargeImage(model: this.model01)
                Text("this.model02.getLoadedImageHeight()=${this.model02.getLoadedImageHeight()}")
                LargeImage(model: this.model02)
                Text("this.model03.canScroll()=${this.model03.canScroll()}").width(100.percent).height(40)
                LargeImage(model: this.model03)
                Text("this.model04.isImageLoaded()=${this.model04.isImageLoaded()}").width(100.percent).height(40)
                LargeImage(model: this.model04)
            }
        }
    }
}

public class CustomOnImageEventListener <: OnImageEventListener {

    var model: LargeImageModel = LargeImageModel()

    init(model: LargeImageModel) {
        this.model = model
    }

    public override func onImageLoaded(): Unit {
        model.getInfo()
    }

    public override func onImageLoadError(): Unit {
        model.getInfo()
    }
}

public class CustomOnStateChangedListener <: OnStateChangedListener {
    var model: LargeImageModel = LargeImageModel()

    init(model: LargeImageModel) {
        this.model = model
    }

    public override func onScaleChanged(newScale: Float32): Unit {
        model.setScale(newScale)
    }
}