.class public Lcom/yanhua/femv2/device/pkg/Spliter$SRet;
.super Ljava/lang/Object;
.source "Spliter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/device/pkg/Spliter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SRet"
.end annotation


# instance fields
.field public length:I

.field public pos:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 20
    iput v0, p0, Lcom/yanhua/femv2/device/pkg/Spliter$SRet;->pos:I

    .line 21
    iput v0, p0, Lcom/yanhua/femv2/device/pkg/Spliter$SRet;->length:I

    return-void
.end method
