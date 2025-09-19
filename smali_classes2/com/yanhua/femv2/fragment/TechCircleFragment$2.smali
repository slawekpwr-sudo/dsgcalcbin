.class Lcom/yanhua/femv2/fragment/TechCircleFragment$2;
.super Ljava/lang/Object;
.source "TechCircleFragment.java"

# interfaces
.implements Lcom/yanhua/femv2/model/tech/UserInfoManager$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/TechCircleFragment;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/TechCircleFragment;

.field final synthetic val$baseGroupId:I

.field final synthetic val$isSale:Z


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/TechCircleFragment;IZ)V
    .locals 0

    .line 266
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$2;->this$0:Lcom/yanhua/femv2/fragment/TechCircleFragment;

    iput p2, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$2;->val$baseGroupId:I

    iput-boolean p3, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$2;->val$isSale:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;Z)V
    .locals 0

    if-eqz p2, :cond_1

    .line 305
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$2;->this$0:Lcom/yanhua/femv2/fragment/TechCircleFragment;

    iget-boolean p2, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$2;->val$isSale:Z

    if-eqz p2, :cond_0

    const p2, 0x7f100541

    goto :goto_0

    :cond_0
    const p2, 0x7f100542

    :goto_0
    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->access$500(Lcom/yanhua/femv2/fragment/TechCircleFragment;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public onSuccess(Ljava/lang/Object;Z)V
    .locals 2

    if-nez p2, :cond_1

    if-eqz p1, :cond_0

    .line 270
    check-cast p1, Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    if-lez p2, :cond_0

    .line 271
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$2;->this$0:Lcom/yanhua/femv2/fragment/TechCircleFragment;

    iget v0, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$2;->val$baseGroupId:I

    invoke-static {p2, p1, v0}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->access$100(Lcom/yanhua/femv2/fragment/TechCircleFragment;Ljava/util/List;I)V

    goto :goto_0

    .line 273
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$2;->this$0:Lcom/yanhua/femv2/fragment/TechCircleFragment;

    const p2, 0x7f100219

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->access$200(Lcom/yanhua/femv2/fragment/TechCircleFragment;Ljava/lang/String;)V

    goto :goto_0

    .line 275
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object p2

    invoke-virtual {p2}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object p2

    if-nez p2, :cond_2

    .line 277
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$2;->this$0:Lcom/yanhua/femv2/fragment/TechCircleFragment;

    invoke-virtual {p1}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$2;->this$0:Lcom/yanhua/femv2/fragment/TechCircleFragment;

    const v0, 0x7f10005b

    invoke-virtual {p2, v0}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 280
    :cond_2
    iget p2, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$2;->val$baseGroupId:I

    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v0

    add-int/2addr p2, v0

    .line 281
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    .line 282
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$2;->this$0:Lcom/yanhua/femv2/fragment/TechCircleFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->access$300(Lcom/yanhua/femv2/fragment/TechCircleFragment;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 283
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$2;->this$0:Lcom/yanhua/femv2/fragment/TechCircleFragment;

    invoke-static {p2}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->access$400(Lcom/yanhua/femv2/fragment/TechCircleFragment;)V

    .line 284
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$2;->this$0:Lcom/yanhua/femv2/fragment/TechCircleFragment;

    check-cast p1, Ljava/util/List;

    iget v0, p0, Lcom/yanhua/femv2/fragment/TechCircleFragment$2;->val$baseGroupId:I

    invoke-static {p2, p1, v0}, Lcom/yanhua/femv2/fragment/TechCircleFragment;->access$100(Lcom/yanhua/femv2/fragment/TechCircleFragment;Ljava/util/List;I)V

    goto :goto_0

    .line 286
    :cond_3
    check-cast p1, Ljava/util/List;

    new-instance v0, Lcom/yanhua/femv2/fragment/TechCircleFragment$2$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/fragment/TechCircleFragment$2$1;-><init>(Lcom/yanhua/femv2/fragment/TechCircleFragment$2;)V

    const-string v1, ""

    invoke-static {p2, v1, p1, v0}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl;->joinGroup(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;)V

    :goto_0
    return-void
.end method
