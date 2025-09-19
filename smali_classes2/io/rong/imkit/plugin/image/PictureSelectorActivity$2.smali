.class Lio/rong/imkit/plugin/image/PictureSelectorActivity$2;
.super Ljava/lang/Object;
.source "PictureSelectorActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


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

    .line 116
    iput-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$2;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    if-nez p3, :cond_0

    return-void

    .line 123
    :cond_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    sput-object p1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItemHolder;->itemList:Ljava/util/ArrayList;

    .line 124
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$2;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$000(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 125
    sget-object p1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItemHolder;->itemList:Ljava/util/ArrayList;

    iget-object p2, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$2;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {p2}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$100(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Ljava/util/List;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    const/4 p1, 0x0

    .line 126
    sput-object p1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItemHolder;->itemSelectedList:Ljava/util/ArrayList;

    goto :goto_1

    .line 128
    :cond_1
    sget-object p1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItemHolder;->itemList:Ljava/util/ArrayList;

    iget-object p2, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$2;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {p2}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$200(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Ljava/util/Map;

    move-result-object p2

    iget-object p4, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$2;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {p4}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$000(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Ljava/lang/String;

    move-result-object p4

    invoke-interface {p2, p4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Collection;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 129
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    sput-object p1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItemHolder;->itemSelectedList:Ljava/util/ArrayList;

    .line 130
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$2;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$200(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 131
    iget-object p4, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$2;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {p4}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$000(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_2

    .line 132
    iget-object p4, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$2;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {p4}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$200(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Ljava/util/Map;

    move-result-object p4

    invoke-interface {p4, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_3
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;

    .line 133
    iget-boolean p5, p4, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;->selected:Z

    if-eqz p5, :cond_3

    .line 134
    sget-object p5, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItemHolder;->itemSelectedList:Ljava/util/ArrayList;

    invoke-virtual {p5, p4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 140
    :cond_4
    :goto_1
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$2;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    const-class p4, Lio/rong/imkit/plugin/image/PicturePreviewActivity;

    invoke-direct {p1, p2, p4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    add-int/lit8 p3, p3, -0x1

    const-string p2, "index"

    .line 141
    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 142
    iget-object p2, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$2;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {p2}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$300(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Z

    move-result p2

    const-string p3, "sendOrigin"

    invoke-virtual {p1, p3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 143
    iget-object p2, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$2;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    const/4 p3, 0x0

    invoke-virtual {p2, p1, p3}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method
