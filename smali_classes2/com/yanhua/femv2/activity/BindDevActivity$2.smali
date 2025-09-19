.class Lcom/yanhua/femv2/activity/BindDevActivity$2;
.super Ljava/lang/Object;
.source "BindDevActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/BindDevActivity;->bindDeviceOk()Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

.field final synthetic val$dlg:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/BindDevActivity;Landroid/app/Dialog;)V
    .locals 0

    .line 367
    iput-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity$2;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/BindDevActivity$2;->val$dlg:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 370
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity$2;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 371
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity$2;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/BindDevActivity;->access$200(Lcom/yanhua/femv2/activity/BindDevActivity;)Z

    move-result p1

    const-string v0, "FIRST_IN"

    if-eqz p1, :cond_0

    .line 372
    new-instance p1, Landroid/content/Intent;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/BindDevActivity$2;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    const-class v2, Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    invoke-direct {p1, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 373
    iget-object v1, p0, Lcom/yanhua/femv2/activity/BindDevActivity$2;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/BindDevActivity;->access$200(Lcom/yanhua/femv2/activity/BindDevActivity;)Z

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 374
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BindDevActivity$2;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/activity/BindDevActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 376
    :cond_0
    new-instance p1, Landroid/content/Intent;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/BindDevActivity$2;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    const-class v2, Lcom/yanhua/femv2/activity/tech/LoginActivity;

    invoke-direct {p1, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 377
    iget-object v1, p0, Lcom/yanhua/femv2/activity/BindDevActivity$2;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/BindDevActivity;->access$200(Lcom/yanhua/femv2/activity/BindDevActivity;)Z

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 378
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BindDevActivity$2;->this$0:Lcom/yanhua/femv2/activity/BindDevActivity;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/activity/BindDevActivity;->startActivity(Landroid/content/Intent;)V

    :goto_0
    return-void
.end method
