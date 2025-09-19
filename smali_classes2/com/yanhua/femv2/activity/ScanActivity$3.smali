.class Lcom/yanhua/femv2/activity/ScanActivity$3;
.super Ljava/lang/Object;
.source "ScanActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/ScanActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/ScanActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/ScanActivity;)V
    .locals 0

    .line 71
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ScanActivity$3;->this$0:Lcom/yanhua/femv2/activity/ScanActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 74
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.PICK"

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 75
    sget-object v0, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    const-string v1, "image/*"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 76
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ScanActivity$3;->this$0:Lcom/yanhua/femv2/activity/ScanActivity;

    const/4 v1, 0x2

    invoke-virtual {v0, p1, v1}, Lcom/yanhua/femv2/activity/ScanActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method
