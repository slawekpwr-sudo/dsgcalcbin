.class Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity$FileDownloadInfo;
.super Ljava/lang/Object;
.source "HexFilePreviewActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "FileDownloadInfo"
.end annotation


# instance fields
.field path:Ljava/lang/String;

.field progress:I

.field state:I

.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;)V
    .locals 0

    .line 288
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity$FileDownloadInfo;->this$0:Lcom/yanhua/femv2/activity/tech/HexFilePreviewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
