.class Lcom/yanhua/femv2/activity/ShopActivity$4;
.super Ljava/lang/Object;
.source "ShopActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/ShopActivity;->openImageChooserActivity()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/ShopActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/ShopActivity;)V
    .locals 0

    .line 413
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity$4;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 2

    .line 416
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity$4;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/ShopActivity;->access$600(Lcom/yanhua/femv2/activity/ShopActivity;)Landroid/webkit/ValueCallback;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 417
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity$4;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/ShopActivity;->access$600(Lcom/yanhua/femv2/activity/ShopActivity;)Landroid/webkit/ValueCallback;

    move-result-object v0

    invoke-interface {v0, v1}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 419
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity$4;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/ShopActivity;->access$300(Lcom/yanhua/femv2/activity/ShopActivity;)Landroid/webkit/ValueCallback;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 420
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity$4;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/ShopActivity;->access$300(Lcom/yanhua/femv2/activity/ShopActivity;)Landroid/webkit/ValueCallback;

    move-result-object v0

    invoke-interface {v0, v1}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 422
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity$4;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/ShopActivity;->access$602(Lcom/yanhua/femv2/activity/ShopActivity;Landroid/webkit/ValueCallback;)Landroid/webkit/ValueCallback;

    .line 423
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity$4;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/ShopActivity;->access$302(Lcom/yanhua/femv2/activity/ShopActivity;Landroid/webkit/ValueCallback;)Landroid/webkit/ValueCallback;

    .line 424
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
