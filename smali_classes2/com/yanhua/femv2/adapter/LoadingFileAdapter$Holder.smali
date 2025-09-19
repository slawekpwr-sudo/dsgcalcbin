.class public Lcom/yanhua/femv2/adapter/LoadingFileAdapter$Holder;
.super Ljava/lang/Object;
.source "LoadingFileAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/adapter/LoadingFileAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Holder"
.end annotation


# instance fields
.field private fileName:Landroid/widget/TextView;

.field private img:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/adapter/LoadingFileAdapter$Holder;)Landroid/widget/ImageView;
    .locals 0

    .line 81
    iget-object p0, p0, Lcom/yanhua/femv2/adapter/LoadingFileAdapter$Holder;->img:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$002(Lcom/yanhua/femv2/adapter/LoadingFileAdapter$Holder;Landroid/widget/ImageView;)Landroid/widget/ImageView;
    .locals 0

    .line 81
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/LoadingFileAdapter$Holder;->img:Landroid/widget/ImageView;

    return-object p1
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/adapter/LoadingFileAdapter$Holder;)Landroid/widget/TextView;
    .locals 0

    .line 81
    iget-object p0, p0, Lcom/yanhua/femv2/adapter/LoadingFileAdapter$Holder;->fileName:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$102(Lcom/yanhua/femv2/adapter/LoadingFileAdapter$Holder;Landroid/widget/TextView;)Landroid/widget/TextView;
    .locals 0

    .line 81
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/LoadingFileAdapter$Holder;->fileName:Landroid/widget/TextView;

    return-object p1
.end method
