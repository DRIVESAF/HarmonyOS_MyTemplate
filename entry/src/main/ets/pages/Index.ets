import router from '@ohos.router'

// 定义图标结构，包含背景和前景资源
interface CustomIcon {
  background: string
  foreground: string
}

// 定义列表项结构，包含自定义图标
interface ComponentItem {
  title: string
  description: string
  icon: CustomIcon
  route: string
}

@Entry
@Component
struct Index {
  private componentList: ComponentItem[] = [
    {
      title: 'Flex',
      description: 'Flex 布局学习',
      icon: {
        background: 'Cyan216',
        foreground: 'bell'
      },
      route: 'view/FlexPage'
    },
    {
      title: 'Column',
      description: 'Column 布局学习',
      icon: {
        background: 'Orange216',
        foreground: 'picture'
      },
      route: 'pages/ColumnPage'
    },
    {
      title: 'Row',
      description: 'Row 布局学习',
      icon: {
        background: 'Pink216',
        foreground: 'location'
      },
      route: 'pages/RowPage'
    },
    {
      title: 'Stack',
      description: 'Stack 布局学习',
      icon: {
        background: 'Purple216',
        foreground: 'comment'
      },
      route: 'pages/StackPage'
    }
  ]

  build() {
    Column() {
      Text('布局学习')
        .fontSize(20)
        .width('100%')
        .textAlign(TextAlign.Center)
        .padding({ bottom: 20 })

      List({ space: 15 }) {
        ForEach(this.componentList, (item: ComponentItem) => {
          ListItem() {
            Row({ space: 15 }) {
              // 分层图片显示
              Stack() {
                // 背景图片
                Image($r(`app.media.${item.icon.background}`))
                  .width(40)
                  .height(40)
                  .objectFit(ImageFit.Cover)
                  .borderRadius(8)

                // 前景图标
                Image($r(`app.media.${item.icon.foreground}`))
                  .width(24)
                  .height(24)
                  .objectFit(ImageFit.Contain)
              }
              .width(40)
              .height(40)

              Column({ space: 5 }) {
                Text(item.title)
                  .fontSize(16)
                  .fontWeight(FontWeight.Medium)
                  .alignSelf(ItemAlign.Start)

                Text(item.description)
                  .fontSize(14)
                  .fontColor('#666666')
                  .alignSelf(ItemAlign.Start)
              }
              .alignItems(HorizontalAlign.Start)
              .layoutWeight(1)

              // 右侧箭头图标
              Image($r('app.media.caretright'))
                .width(24)
                .height(24)
                .objectFit(ImageFit.Contain)
                .opacity(0.6) // 轻微透明，不喧宾夺主
            }
            .width('100%')
            .padding(20)
            .backgroundColor('#FFFFFF')
            .borderRadius(12)
            .shadow({
              radius: 4,
              color: '#00000010',
              offsetX: 0,
              offsetY: 2
            })
          }
          .onClick(() => {
            router.pushUrl({
              url: item.route
            }).catch((err: Error) => {
              console.error('路由跳转失败:', err.message)
            })
          })
        })
      }
      .layoutWeight(1)
      .padding({ left: 20, right: 20, bottom: 20 })
    }
    .height('100%')
    .backgroundColor('#F2F2F7')
    .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP, SafeAreaEdge.BOTTOM])
  }
}
