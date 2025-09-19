.class final Lcom/yanhua/femv2/adapter/FileManagerAdapter$Holder;
.super Ljava/lang/Object;
.source "FileManagerAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/adapter/FileManagerAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Holder"
.end annotation


# instance fields
.field fileIconView:Landroid/widget/ImageView;

.field fileNameView:Landroid/widget/TextView;

.field fileSizeView:Landroid/widget/TextView;

.field lastModifiedView:Landroid/widget/TextView;

.field final synthetic this$0:Lcom/yanhua/femv2/adapter/FileManagerAdapter;


# direct methods
.method public constructor <init>(Lcom/yanhua/femv2/adapter/FileManagerAdapter;)V
    .locals 0

    .line 112
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/FileManagerAdapter$Holder;->this$0:Lcom/yanhua/femv2/adapter/FileManagerAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
