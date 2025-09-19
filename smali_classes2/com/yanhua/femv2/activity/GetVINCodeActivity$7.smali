.class Lcom/yanhua/femv2/activity/GetVINCodeActivity$7;
.super Ljava/lang/Object;
.source "GetVINCodeActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/GetVINCodeActivity;->queryvininfor()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/GetVINCodeActivity;

.field final synthetic val$content:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/GetVINCodeActivity;Ljava/lang/String;)V
    .locals 0

    .line 334
    iput-object p1, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity$7;->this$0:Lcom/yanhua/femv2/activity/GetVINCodeActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity$7;->val$content:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 337
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity$7;->this$0:Lcom/yanhua/femv2/activity/GetVINCodeActivity;

    invoke-virtual {v1}, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->getApplication()Landroid/app/Application;

    move-result-object v1

    const-class v2, Lcom/yanhua/femv2/activity/ListVincodeActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 338
    iget-object v1, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity$7;->val$content:Ljava/lang/String;

    const-string v2, "content"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 339
    iget-object v1, p0, Lcom/yanhua/femv2/activity/GetVINCodeActivity$7;->this$0:Lcom/yanhua/femv2/activity/GetVINCodeActivity;

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/activity/GetVINCodeActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
