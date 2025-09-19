.class Lio/rong/imkit/plugin/image/PictureSelectorActivity$5;
.super Ljava/lang/Object;
.source "PictureSelectorActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/plugin/image/PictureSelectorActivity;->initView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;


# direct methods
.method constructor <init>(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)V
    .locals 0

    .line 175
    iput-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$5;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 178
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    sput-object p1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItemHolder;->itemList:Ljava/util/ArrayList;

    .line 179
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$5;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$200(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 180
    iget-object v1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$5;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {v1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$200(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;

    .line 181
    iget-boolean v2, v1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;->selected:Z

    if-eqz v2, :cond_1

    .line 182
    sget-object v2, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItemHolder;->itemList:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    .line 186
    sput-object p1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItemHolder;->itemSelectedList:Ljava/util/ArrayList;

    .line 187
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$5;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    const-class v1, Lio/rong/imkit/plugin/image/PicturePreviewActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 188
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$5;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {v0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$300(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Z

    move-result v0

    const-string v1, "sendOrigin"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 189
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$5;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method
