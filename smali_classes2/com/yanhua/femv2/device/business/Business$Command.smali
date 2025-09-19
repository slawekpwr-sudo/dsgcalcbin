.class public Lcom/yanhua/femv2/device/business/Business$Command;
.super Ljava/lang/Object;
.source "Business.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/device/business/Business;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Command"
.end annotation


# static fields
.field public static final CMD_009B:I = 0x9b

.field public static final CMD_5104:I = 0x5104

.field public static final CMD_6107:I = 0x6107

.field public static final CMD_6108:I = 0x6108

.field public static final CMD_6201:I = 0x6201

.field public static final CMD_6202:I = 0x6202

.field public static final CMD_6203:I = 0x6203

.field public static final CMD_7106:I = 0x7106

.field public static final CMD_7109:I = 0x7109

.field public static final CMD_ACK:S = 0x4000s

.field public static final CMD_DOWNLOAD_2203:I = 0x2203

.field public static final CMD_E001:S = -0x1fffs

.field public static final CMD_E002:S = -0x1ffes

.field public static final CMD_E003:S = -0x1ffds

.field public static final CMD_E004:S = -0x1ffcs

.field public static final CMD_E005:S = -0x1ffbs

.field public static final CMD_GENERAL_DOWNLOAD_2108:I = 0x2108

.field public static final CMD_GENERAL_UPLOAD_2107:I = 0x2107

.field public static final CMD_MD5_2202:I = 0x2202

.field public static final CMD_NET_TEST:S = 0x1301s

.field public static final CMD_OVER:S = 0x1201s

.field public static final CMD_OVER_BUSINESS:S = 0x5201s

.field public static final CMD_QUIT:S = 0x1101s

.field public static final CMD_UPLOAD_2201:I = 0x2201


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/business/Business;


# direct methods
.method public constructor <init>(Lcom/yanhua/femv2/device/business/Business;)V
    .locals 0

    .line 203
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/Business$Command;->this$0:Lcom/yanhua/femv2/device/business/Business;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
