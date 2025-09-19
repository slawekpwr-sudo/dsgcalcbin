.class Lcom/yanhua/femv2/activity/BindDevActivity$1$1;
.super Ljava/lang/Object;
.source "BindDevActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/BindDevActivity$1;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/BindDevActivity$1;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/BindDevActivity$1;)V
    .locals 0

    .line 127
    iput-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity$1$1;->this$1:Lcom/yanhua/femv2/activity/BindDevActivity$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 130
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BindDevActivity$1$1;->this$1:Lcom/yanhua/femv2/activity/BindDevActivity$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/BindDevActivity$1;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    iget-boolean v0, v0, Lcom/yanhua/femv2/activity/BindDevActivity;->isActivitylive:Z

    if-eqz v0, :cond_0

    .line 131
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/common/AppContext;->closeActivitis()V

    .line 133
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/BindDevActivity$1$1;->this$1:Lcom/yanhua/femv2/activity/BindDevActivity$1;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/BindDevActivity$1;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    const-class v2, Lcom/yanhua/femv2/activity/MainActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 134
    iget-object v1, p0, Lcom/yanhua/femv2/activity/BindDevActivity$1$1;->this$1:Lcom/yanhua/femv2/activity/BindDevActivity$1;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/BindDevActivity$1;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/activity/BindDevActivity;->startActivity(Landroid/content/Intent;)V

    :cond_0
    return-void
.end method
