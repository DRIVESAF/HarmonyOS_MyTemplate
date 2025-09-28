import router from '@ohos.router'

// 图标结构
interface CustomIcon {
  background: string
  foreground: string
}

// 列表项结构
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
        background: 'cyan216',
        foreground: 'bell'
      },
      route: 'view/FlexPage'
    },
    {
      title: 'Column',
      description: 'Column 布局学习',
      icon: {
        background: 'orange216',
        foreground: 'picture'
      },
      route: 'pages/ColumnPage'
    },
    {
      title: 'Row',
      description: 'Row 布局学习',
      icon: {
        background: 'pink216',
        foreground: 'location'
      },
      route: 'pages/RowPage'
    },
    {
      title: 'Stack',
      description: 'Stack 布局学习',
      icon: {
        background: 'purple216',
        foreground: 'comment'
      },
      route: 'pages/StackPage'
    }
  ]

  // 安全获取资源的方法
  private getImageResource(resourceName: string): Resource {
    try {
      // 尝试直接获取资源
      const resource = $r(`app.media.${resourceName}`);
      return resource;
    } catch (error) {
      console.error(`资源 ${resourceName} 不存在:`, error);
      // 返回一个默认资源作为备选
      return $r('app.media.cyan216');
    }
  }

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
              // 改进的分层图片显示
              Stack() {
                // 背景图片 - 使用安全获取资源的方法
                Image(this.getImageResource(item.icon.background))
                  .width(40)
                  .height(40)
                  .objectFit(ImageFit.Cover)
                  .borderRadius(8)
                  .onError((error) => {
                    console.error(`背景图 ${item.icon.background} 加载失败:`, error);
                  })

                // 前景图标 - 使用安全获取资源的方法
                Image(this.getImageResource(item.icon.foreground))
                  .width(24)
                  .height(24)
                  .objectFit(ImageFit.Contain)
                  .onError((error) => {
                    console.error(`前景图 ${item.icon.foreground} 加载失败:`, error);
                  })
              }
              .width(40)
              .height(40)
              .align(Alignment.Center)
              .backgroundColor('#f0f0f0')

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
                .opacity(0.6)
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
    .backgroundColor('#ffededf3')
    .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP, SafeAreaEdge.BOTTOM])
  }
}
