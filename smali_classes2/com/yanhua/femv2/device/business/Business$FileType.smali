.class public Lcom/yanhua/femv2/device/business/Business$FileType;
.super Ljava/lang/Object;
.source "Business.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/device/business/Business;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FileType"
.end annotation


# static fields
.field public static final FILE_TYPE_CAN_LOG:I = 0x1

.field public static final FILE_TYPE_CODE_DATA:I = 0x5

.field public static final FILE_TYPE_DEFAULT:I = 0x0

.field public static final FILE_TYPE_EEPROM_DATA:I = 0x3

.field public static final FILE_TYPE_FLASH_DATA:I = 0x4

.field public static final FILE_TYPE_MOBILE_LOG:I = 0xffff

.field public static final FILE_TYPE_PROGRAMME:I = 0x6

.field public static final FILE_TYPE_SECURITY_DATA:I = 0x2


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 150
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
