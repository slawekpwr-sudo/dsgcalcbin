.class public final Lio/netty/util/internal/EmptyArrays;
.super Ljava/lang/Object;
.source "EmptyArrays.java"


# static fields
.field public static final EMPTY_BOOLEANS:[Z

.field public static final EMPTY_BYTES:[B

.field public static final EMPTY_BYTE_BUFFERS:[Ljava/nio/ByteBuffer;

.field public static final EMPTY_CERTIFICATES:[Ljava/security/cert/Certificate;

.field public static final EMPTY_CHARS:[C

.field public static final EMPTY_CLASSES:[Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field public static final EMPTY_DOUBLES:[D

.field public static final EMPTY_FLOATS:[F

.field public static final EMPTY_INTS:[I

.field public static final EMPTY_JAVAX_X509_CERTIFICATES:[Ljavax/security/cert/X509Certificate;

.field public static final EMPTY_LONGS:[J

.field public static final EMPTY_OBJECTS:[Ljava/lang/Object;

.field public static final EMPTY_SHORTS:[S

.field public static final EMPTY_STACK_TRACE:[Ljava/lang/StackTraceElement;

.field public static final EMPTY_STRINGS:[Ljava/lang/String;

.field public static final EMPTY_X509_CERTIFICATES:[Ljava/security/cert/X509Certificate;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x0

    new-array v1, v0, [B

    .line 25
    sput-object v1, Lio/netty/util/internal/EmptyArrays;->EMPTY_BYTES:[B

    new-array v1, v0, [C

    .line 26
    sput-object v1, Lio/netty/util/internal/EmptyArrays;->EMPTY_CHARS:[C

    new-array v1, v0, [Z

    .line 27
    sput-object v1, Lio/netty/util/internal/EmptyArrays;->EMPTY_BOOLEANS:[Z

    new-array v1, v0, [D

    .line 28
    sput-object v1, Lio/netty/util/internal/EmptyArrays;->EMPTY_DOUBLES:[D

    new-array v1, v0, [F

    .line 29
    sput-object v1, Lio/netty/util/internal/EmptyArrays;->EMPTY_FLOATS:[F

    new-array v1, v0, [I

    .line 30
    sput-object v1, Lio/netty/util/internal/EmptyArrays;->EMPTY_INTS:[I

    new-array v1, v0, [S

    .line 31
    sput-object v1, Lio/netty/util/internal/EmptyArrays;->EMPTY_SHORTS:[S

    new-array v1, v0, [J

    .line 32
    sput-object v1, Lio/netty/util/internal/EmptyArrays;->EMPTY_LONGS:[J

    new-array v1, v0, [Ljava/lang/Object;

    .line 33
    sput-object v1, Lio/netty/util/internal/EmptyArrays;->EMPTY_OBJECTS:[Ljava/lang/Object;

    new-array v1, v0, [Ljava/lang/Class;

    .line 34
    sput-object v1, Lio/netty/util/internal/EmptyArrays;->EMPTY_CLASSES:[Ljava/lang/Class;

    new-array v1, v0, [Ljava/lang/String;

    .line 35
    sput-object v1, Lio/netty/util/internal/EmptyArrays;->EMPTY_STRINGS:[Ljava/lang/String;

    new-array v1, v0, [Ljava/lang/StackTraceElement;

    .line 36
    sput-object v1, Lio/netty/util/internal/EmptyArrays;->EMPTY_STACK_TRACE:[Ljava/lang/StackTraceElement;

    new-array v1, v0, [Ljava/nio/ByteBuffer;

    .line 37
    sput-object v1, Lio/netty/util/internal/EmptyArrays;->EMPTY_BYTE_BUFFERS:[Ljava/nio/ByteBuffer;

    new-array v1, v0, [Ljava/security/cert/Certificate;

    .line 38
    sput-object v1, Lio/netty/util/internal/EmptyArrays;->EMPTY_CERTIFICATES:[Ljava/security/cert/Certificate;

    new-array v1, v0, [Ljava/security/cert/X509Certificate;

    .line 39
    sput-object v1, Lio/netty/util/internal/EmptyArrays;->EMPTY_X509_CERTIFICATES:[Ljava/security/cert/X509Certificate;

    new-array v0, v0, [Ljavax/security/cert/X509Certificate;

    .line 40
    sput-object v0, Lio/netty/util/internal/EmptyArrays;->EMPTY_JAVAX_X509_CERTIFICATES:[Ljavax/security/cert/X509Certificate;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
