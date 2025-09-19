.class public Lcom/yanhua/femv2/net/message/YHMessageConst;
.super Ljava/lang/Object;
.source "YHMessageConst.java"


# static fields
.field public static final HEAD:[B

.field public static final LENGTH_MSG_FIXED:I = 0x19

.field public static final SIZEOF_CHECKSUM:I = 0x0

.field public static final SIZEOF_CMD:I = 0x4

.field public static final SIZEOF_DATA_FIELD:I = 0x2

.field public static final SIZEOF_DSTID:I = 0x4

.field public static final SIZEOF_FIELDCNT:I = 0x2

.field public static final SIZEOF_FLAG:I = 0x2

.field public static final SIZEOF_HEAD:I = 0x2

.field public static final SIZEOF_LENGTH:I = 0x4

.field public static final SIZEOF_ROLE:I = 0x1

.field public static final SIZEOF_SRCID:I = 0x4

.field public static final SIZEOF_TAIL:I = 0x2

.field public static final TAIL:[B


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x2

    new-array v1, v0, [B

    .line 30
    fill-array-data v1, :array_0

    sput-object v1, Lcom/yanhua/femv2/net/message/YHMessageConst;->HEAD:[B

    new-array v0, v0, [B

    .line 31
    fill-array-data v0, :array_1

    sput-object v0, Lcom/yanhua/femv2/net/message/YHMessageConst;->TAIL:[B

    return-void

    :array_0
    .array-data 1
        -0x6t
        -0x5t
    .end array-data

    nop

    :array_1
    .array-data 1
        -0x41t
        -0x51t
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
