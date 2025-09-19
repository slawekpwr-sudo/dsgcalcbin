.class public Lcom/yanhua/femv2/adapter/HexAdapter$Holder;
.super Ljava/lang/Object;
.source "HexAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/adapter/HexAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Holder"
.end annotation


# instance fields
.field address:Landroid/widget/TextView;

.field ascii:Landroid/widget/EditText;

.field editor:Lcom/yanhua/femv2/ui/SimpleEditor;

.field position:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 395
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
