.class public Lcom/yanhua/femv2/acdp2tcp/ConstDefine;
.super Ljava/lang/Object;
.source "ConstDefine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/acdp2tcp/ConstDefine$DeviceActionType;
    }
.end annotation


# static fields
.field public static volatile CURRENT_VERSION_NUMBER:I = -0x1

.field public static final DEF_CONNECT_TIMEOUT:I = 0x2710

.field public static final DEF_RECV_BUFFER_SIZE:I = 0x2800

.field public static final DEF_RECV_TIMEOUT:I = 0xbb8

.field public static final DEF_RECV_TIMEOUT_TCP:I = 0x36ee80

.field public static final DEF_SEND_BUFFER_SIZE:I = 0x2800

.field public static volatile LOAD_DEV_STATUE:I = 0x0

.field public static volatile isAreadyUpdateShowIcon:Z = false


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
