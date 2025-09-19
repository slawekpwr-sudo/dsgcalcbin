.class Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider$ViewHolder;
.super Ljava/lang/Object;
.source "FileMessageProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ViewHolder"
.end annotation


# instance fields
.field cancelButton:Landroid/widget/RelativeLayout;

.field canceledMessage:Landroid/widget/TextView;

.field cancleDownload:Landroid/widget/TextView;

.field delete:Landroid/widget/TextView;

.field download:Landroid/widget/TextView;

.field fileName:Landroid/widget/TextView;

.field fileSize:Landroid/widget/TextView;

.field fileTypeImage:Landroid/widget/ImageView;

.field fileUploadProgress:Landroid/widget/ProgressBar;

.field forward:Landroid/widget/TextView;

.field message:Landroid/widget/LinearLayout;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 334
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
