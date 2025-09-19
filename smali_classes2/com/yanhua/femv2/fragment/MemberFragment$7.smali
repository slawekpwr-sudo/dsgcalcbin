.class Lcom/yanhua/femv2/fragment/MemberFragment$7;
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

    .line 239
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/MemberFragment$7;->this$0:Lcom/yanhua/femv2/fragment/MemberFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 242
    sget-object p1, Lcom/yanhua/femv2/fragment/MemberFragment;->TAG:Ljava/lang/String;

    const-string v0, "setOnClickListener"

    const-string v1, "ftpTv"

    invoke-static {p1, v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 244
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/MemberFragment$7;->this$0:Lcom/yanhua/femv2/fragment/MemberFragment;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p1, Lcom/yanhua/femv2/fragment/MemberFragment;->mContext:Landroid/content/Context;

    const-class v2, Lcom/yanhua/femv2/activity/UserFileActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/fragment/MemberFragment;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
