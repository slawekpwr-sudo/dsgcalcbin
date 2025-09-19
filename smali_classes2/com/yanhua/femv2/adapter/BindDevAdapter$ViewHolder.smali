.class Lcom/yanhua/femv2/adapter/BindDevAdapter$ViewHolder;
.super Ljava/lang/Object;
.source "BindDevAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/adapter/BindDevAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ViewHolder"
.end annotation


# instance fields
.field public deviceIdtV:Landroid/widget/TextView;

.field public deviceNameTv:Landroid/widget/TextView;

.field public tagTv:Landroid/widget/TextView;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 93
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/yanhua/femv2/adapter/BindDevAdapter$1;)V
    .locals 0

    .line 93
    invoke-direct {p0}, Lcom/yanhua/femv2/adapter/BindDevAdapter$ViewHolder;-><init>()V

    return-void
.end method
