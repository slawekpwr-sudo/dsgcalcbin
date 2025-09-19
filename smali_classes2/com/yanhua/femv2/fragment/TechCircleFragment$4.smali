.class Lcom/yanhua/femv2/fragment/TechCircleFragment$4;
.super Ljava/lang/Object;
.source "TechCircleFragment.java"

# interfaces
.implements Lcom/yanhua/femv2/model/tech/UserInfoManager$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/TechCircleFragment;->loadData()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/TechCircleFragment;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/TechCircleFragment;)V
    .locals 0

    .line 377
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$4;->this$0:Lcom/yanhua/femv2/fragment/TechCircleFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;Z)V
    .locals 1

    if-eqz p2, :cond_1

    .line 388
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$4;->this$0:Lcom/yanhua/femv2/fragment/TechCircleFragment;

    invoke-virtual {p2}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->getContext()Landroid/content/Context;

    move-result-object p2

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$4;->this$0:Lcom/yanhua/femv2/fragment/TechCircleFragment;

    const v0, 0x7f10020c

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-static {p2, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public onSuccess(Ljava/lang/Object;Z)V
    .locals 3

    .line 380
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$4;->this$0:Lcom/yanhua/femv2/fragment/TechCircleFragment;

    invoke-static {p2}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->access$400(Lcom/yanhua/femv2/fragment/TechCircleFragment;)V

    .line 381
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$4;->this$0:Lcom/yanhua/femv2/fragment/TechCircleFragment;

    invoke-static {p2}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->access$600(Lcom/yanhua/femv2/fragment/TechCircleFragment;)Lcom/yanhua/femv2/adapter/FriendListAdapter;

    move-result-object p2

    check-cast p1, Ljava/util/Map;

    invoke-virtual {p2, p1}, Lcom/yanhua/femv2/adapter/FriendListAdapter;->setData(Ljava/util/Map;)V

    .line 382
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$4;->this$0:Lcom/yanhua/femv2/fragment/TechCircleFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->access$700(Lcom/yanhua/femv2/fragment/TechCircleFragment;)Landroid/widget/TextView;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$4;->this$0:Lcom/yanhua/femv2/fragment/TechCircleFragment;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p2}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->access$600(Lcom/yanhua/femv2/fragment/TechCircleFragment;)Lcom/yanhua/femv2/adapter/FriendListAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/adapter/FriendListAdapter;->getTotalCount()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const v1, 0x7f100188

    invoke-virtual {p2, v1, v0}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
