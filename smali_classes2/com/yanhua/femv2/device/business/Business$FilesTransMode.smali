.class public Lcom/yanhua/femv2/device/business/Business$FilesTransMode;
.super Ljava/lang/Object;
.source "Business.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/device/business/Business;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FilesTransMode"
.end annotation


# static fields
.field public static final CANLogDataTrans:I = 0x1

.field public static final DownloadFiles:I = 0x3

.field public static final None:I = 0x0

.field public static final ReceivingFiles:I = 0x2


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 126
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
