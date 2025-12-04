@Entry
@Component
struct Index {
  build() {
    Column() {
      Button("全圆")
        .onClick(() => {
          this.startPage("FullPage")
        })
      Button("左半边")
        .margin({ top: 10 })
        .onClick(() => {
          this.startPage("LeftHalfPage")
        })
      Button("右半边")
        .margin({ top: 10 })
        .onClick(() => {
          this.startPage("RightHalfPage")
        })
      Button("上半边")
        .margin({ top: 10 })
        .onClick(() => {
          this.startPage("TopHalfPage")
        })
      Button("下半边")
        .margin({ top: 10 })
        .onClick(() => {
          this.startPage("BottomHalfPage")
        })
      Button("左上四分之一")
        .margin({ top: 10 })
        .onClick(() => {
          this.startPage("TopLeftQuarterPage")
        })
      Button("右上四分之一")
        .margin({ top: 10 })
        .onClick(() => {
          this.startPage("TopRightQuarterPage")
        })
      Button("左下四分之一")
        .margin({ top: 10 })
        .onClick(() => {
          this.startPage("BottomLeftQuarterPage")
        })
      Button("右下四分之一")
        .margin({ top: 10 })
        .onClick(() => {
          this.startPage("BottomRightQuarterPage")
        })
    }
    .height('100%')
    .width('100%')
  }

  private startPage(name: string) {
    this.getUIContext().getRouter().pushUrl({ url: "pages/" + name })
  }
}