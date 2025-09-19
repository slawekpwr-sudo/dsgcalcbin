.class Lcom/yanhua/femv2/activity/ShopActivity$5;
.super Ljava/lang/Object;
.source "ShopActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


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

    .line 395
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity$5;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 398
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity$5;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/ShopActivity;->access$700(Lcom/yanhua/femv2/activity/ShopActivity;)[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, p2

    iget-object v1, p0, Lcom/yanhua/femv2/activity/ShopActivity$5;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/ShopActivity;->access$700(Lcom/yanhua/femv2/activity/ShopActivity;)[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 400
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x13

    if-ge p2, v0, :cond_0

    .line 401
    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.intent.action.GET_CONTENT"

    invoke-direct {p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v0, "image/*"

    .line 402
    invoke-virtual {p2, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_0

    .line 404
    :cond_0
    new-instance p2, Landroid/content/Intent;

    sget-object v0, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    const-string v1, "android.intent.action.PICK"

    invoke-direct {p2, v1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 406
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity$5;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    const/16 v1, 0x2710

    invoke-virtual {v0, p2, v1}, Lcom/yanhua/femv2/activity/ShopActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_1

    .line 407
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity$5;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/ShopActivity;->access$700(Lcom/yanhua/femv2/activity/ShopActivity;)[Ljava/lang/String;

    move-result-object v0

    aget-object p2, v0, p2

    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity$5;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/ShopActivity;->access$700(Lcom/yanhua/femv2/activity/ShopActivity;)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    aget-object v0, v0, v1

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 408
    iget-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity$5;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    invoke-static {p2}, Lcom/yanhua/femv2/activity/ShopActivity;->access$800(Lcom/yanhua/femv2/activity/ShopActivity;)V

    .line 410
    :cond_2
    :goto_1
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
