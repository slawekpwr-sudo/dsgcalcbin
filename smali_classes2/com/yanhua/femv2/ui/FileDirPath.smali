.class public Lcom/yanhua/femv2/ui/FileDirPath;
.super Landroid/widget/LinearLayout;
.source "FileDirPath.java"


# instance fields
.field private mCurrentPath:Ljava/lang/String;

.field private mRootPath:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 19
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/ui/FileDirPath;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 23
    invoke-direct {p0, p1, p2, v0}, Lcom/yanhua/femv2/ui/FileDirPath;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    .line 27
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v0, 0x0

    .line 28
    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/yanhua/femv2/ui/FileDirPath;->init(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 33
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 34
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/yanhua/femv2/ui/FileDirPath;->init(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method


# virtual methods
.method public init(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    return-void
.end method

.method public setCurrentPath(Ljava/lang/String;)V
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/yanhua/femv2/ui/FileDirPath;->mCurrentPath:Ljava/lang/String;

    return-void
.end method

.method public setRootPath(Ljava/lang/String;)V
    .locals 0

    .line 41
    iput-object p1, p0, Lcom/yanhua/femv2/ui/FileDirPath;->mRootPath:Ljava/lang/String;

    return-void
.end method
