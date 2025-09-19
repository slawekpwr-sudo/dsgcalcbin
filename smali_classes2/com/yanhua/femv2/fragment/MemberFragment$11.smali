.class Lcom/yanhua/femv2/fragment/MemberFragment$11;
.super Ljava/lang/Object;
.source "MemberFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/MemberFragment;->initView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/MemberFragment;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/MemberFragment;)V
    .locals 0

    .line 305
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/MemberFragment$11;->this$0:Lcom/yanhua/femv2/fragment/MemberFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 308
    sget-object p1, Lcom/yanhua/femv2/fragment/MemberFragment;->TAG:Ljava/lang/String;

    const-string v0, "setOnClickListener"

    const-string v1, "logoutText"

    invoke-static {p1, v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 309
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->setLoginInfo(Lcom/yanhua/femv2/model/tech/LoginInfo;)V

    .line 310
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->setRongLogin(Z)V

    .line 311
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/MemberFragment$11;->this$0:Lcom/yanhua/femv2/fragment/MemberFragment;

    invoke-static {p1, v1, v0}, Lcom/yanhua/femv2/fragment/MemberFragment;->access$100(Lcom/yanhua/femv2/fragment/MemberFragment;ZLjava/lang/String;)V

    .line 312
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object p1

    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object p1

    const-string v1, "login_token"

    .line 313
    invoke-virtual {p1, v1, v0}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->put(Ljava/lang/String;Ljava/lang/String;)Z

    .line 314
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object p1

    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object p1

    const-string v1, "rong_token"

    .line 315
    invoke-virtual {p1, v1, v0}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->put(Ljava/lang/String;Ljava/lang/String;)Z

    .line 317
    invoke-static {}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->getInstance()Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->disconnect()V

    .line 319
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/MemberFragment$11;->this$0:Lcom/yanhua/femv2/fragment/MemberFragment;

    iget-object p1, p1, Lcom/yanhua/femv2/fragment/MemberFragment;->mContext:Landroid/content/Context;

    new-instance v0, Landroid/content/Intent;

    const-string v1, "user_logout_event"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method
