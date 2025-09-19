.class Lcom/yanhua/femv2/fragment/MemberFragment$10;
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

    .line 296
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/MemberFragment$10;->this$0:Lcom/yanhua/femv2/fragment/MemberFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 299
    sget-object p1, Lcom/yanhua/femv2/fragment/MemberFragment;->TAG:Ljava/lang/String;

    const-string v0, "setOnClickListener"

    const-string v1, "tv_user_name"

    invoke-static {p1, v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 300
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/MemberFragment$10;->this$0:Lcom/yanhua/femv2/fragment/MemberFragment;

    iget-object v0, v0, Lcom/yanhua/femv2/fragment/MemberFragment;->mContext:Landroid/content/Context;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object p1

    const-string v0, "is_login_from_member"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->put(Ljava/lang/String;Z)V

    .line 301
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/MemberFragment$10;->this$0:Lcom/yanhua/femv2/fragment/MemberFragment;

    iget-object p1, p1, Lcom/yanhua/femv2/fragment/MemberFragment;->mContext:Landroid/content/Context;

    const-class v0, Lcom/yanhua/femv2/activity/tech/LoginActivity;

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/UIHelper;->showActivity(Landroid/content/Context;Ljava/lang/Class;)V

    return-void
.end method
