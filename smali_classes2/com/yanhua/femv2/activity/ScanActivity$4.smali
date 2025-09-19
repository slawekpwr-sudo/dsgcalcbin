.class Lcom/yanhua/femv2/activity/ScanActivity$4;
.super Landroid/os/AsyncTask;
.source "ScanActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/ScanActivity;->onActivityResult(IILandroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/ScanActivity;

.field final synthetic val$path:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/ScanActivity;Ljava/lang/String;)V
    .locals 0

    .line 140
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ScanActivity$4;->this$0:Lcom/yanhua/femv2/activity/ScanActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/ScanActivity$4;->val$path:Ljava/lang/String;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 140
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/ScanActivity$4;->doInBackground([Ljava/lang/Void;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/String;
    .locals 0

    .line 143
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ScanActivity$4;->val$path:Ljava/lang/String;

    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-static {p1}, Lcn/bingoogolapple/qrcode/zxing/QRCodeDecoder;->syncDecodeQRCode(Landroid/graphics/Bitmap;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 140
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/ScanActivity$4;->onPostExecute(Ljava/lang/String;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/String;)V
    .locals 3

    .line 147
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 149
    :cond_0
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/ScanActivity$4;->this$0:Lcom/yanhua/femv2/activity/ScanActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/ScanActivity;->access$000(Lcom/yanhua/femv2/activity/ScanActivity;)Landroid/content/Context;

    move-result-object v1

    const-class v2, Lcom/yanhua/femv2/activity/ShopActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "load_url_key"

    .line 150
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 151
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ScanActivity$4;->this$0:Lcom/yanhua/femv2/activity/ScanActivity;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/activity/ScanActivity;->startActivity(Landroid/content/Intent;)V

    .line 152
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ScanActivity$4;->this$0:Lcom/yanhua/femv2/activity/ScanActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/ScanActivity;->finish()V

    :goto_0
    return-void
.end method
