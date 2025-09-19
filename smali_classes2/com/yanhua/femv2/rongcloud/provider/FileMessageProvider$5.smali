.class Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$5;
.super Ljava/lang/Object;
.source "FileMessageProvider.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->showFriendListDialogForward(Lio/rong/message/FileMessage;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;

.field final synthetic val$groupSelect:Landroid/view/View;

.field final synthetic val$list:Landroid/widget/ListView;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;Landroid/view/View;Landroid/widget/ListView;)V
    .locals 0

    .line 489
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$5;->this$0:Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;

    iput-object p2, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$5;->val$groupSelect:Landroid/view/View;

    iput-object p3, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$5;->val$list:Landroid/widget/ListView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    const/4 p1, 0x0

    .line 492
    sput-boolean p1, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->isFriend:Z

    .line 493
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$5;->val$groupSelect:Landroid/view/View;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 494
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$5;->this$0:Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->access$002(Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;Ljava/util/List;)Ljava/util/List;

    .line 495
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$5;->this$0:Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;

    invoke-static {p1}, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->access$000(Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$5;->this$0:Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;

    invoke-static {p1}, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->access$000(Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_0

    .line 496
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$5;->this$0:Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;

    new-instance v0, Lcom/yanhua/femv2/adapter/GroupListAdapter;

    invoke-static {p1}, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->access$200(Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/yanhua/femv2/adapter/GroupListAdapter;-><init>(Landroid/content/Context;)V

    invoke-static {p1, v0}, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->access$102(Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;Lcom/yanhua/femv2/adapter/GroupListAdapter;)Lcom/yanhua/femv2/adapter/GroupListAdapter;

    .line 497
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$5;->this$0:Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;

    invoke-static {p1}, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->access$100(Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;)Lcom/yanhua/femv2/adapter/GroupListAdapter;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$5;->this$0:Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;

    invoke-static {v0}, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->access$000(Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/adapter/GroupListAdapter;->setData(Ljava/util/List;)V

    .line 499
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$5;->val$list:Landroid/widget/ListView;

    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$5;->this$0:Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;

    invoke-static {v0}, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;->access$100(Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;)Lcom/yanhua/femv2/adapter/GroupListAdapter;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    return-void
.end method
