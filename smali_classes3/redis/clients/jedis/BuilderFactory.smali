.class public final Lredis/clients/jedis/BuilderFactory;
.super Ljava/lang/Object;
.source "BuilderFactory.java"


# static fields
.field public static final BOOLEAN:Lredis/clients/jedis/Builder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lredis/clients/jedis/Builder<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public static final BYTE_ARRAY:Lredis/clients/jedis/Builder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lredis/clients/jedis/Builder<",
            "[B>;"
        }
    .end annotation
.end field

.field public static final BYTE_ARRAY_LIST:Lredis/clients/jedis/Builder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lredis/clients/jedis/Builder<",
            "Ljava/util/List<",
            "[B>;>;"
        }
    .end annotation
.end field

.field public static final BYTE_ARRAY_MAP:Lredis/clients/jedis/Builder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lredis/clients/jedis/Builder<",
            "Ljava/util/Map<",
            "[B[B>;>;"
        }
    .end annotation
.end field

.field public static final BYTE_ARRAY_ZSET:Lredis/clients/jedis/Builder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lredis/clients/jedis/Builder<",
            "Ljava/util/Set<",
            "[B>;>;"
        }
    .end annotation
.end field

.field public static final DOUBLE:Lredis/clients/jedis/Builder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lredis/clients/jedis/Builder<",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation
.end field

.field public static final EVAL_BINARY_RESULT:Lredis/clients/jedis/Builder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lredis/clients/jedis/Builder<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public static final EVAL_RESULT:Lredis/clients/jedis/Builder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lredis/clients/jedis/Builder<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public static final GEORADIUS_WITH_PARAMS_RESULT:Lredis/clients/jedis/Builder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lredis/clients/jedis/Builder<",
            "Ljava/util/List<",
            "Lredis/clients/jedis/GeoRadiusResponse;",
            ">;>;"
        }
    .end annotation
.end field

.field public static final GEO_COORDINATE_LIST:Lredis/clients/jedis/Builder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lredis/clients/jedis/Builder<",
            "Ljava/util/List<",
            "Lredis/clients/jedis/GeoCoordinate;",
            ">;>;"
        }
    .end annotation
.end field

.field public static final LONG:Lredis/clients/jedis/Builder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lredis/clients/jedis/Builder<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field public static final LONG_LIST:Lredis/clients/jedis/Builder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lredis/clients/jedis/Builder<",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;>;"
        }
    .end annotation
.end field

.field public static final PUBSUB_NUMSUB_MAP:Lredis/clients/jedis/Builder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lredis/clients/jedis/Builder<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field public static final STRING:Lredis/clients/jedis/Builder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lredis/clients/jedis/Builder<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final STRING_LIST:Lredis/clients/jedis/Builder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lredis/clients/jedis/Builder<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field public static final STRING_MAP:Lredis/clients/jedis/Builder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lredis/clients/jedis/Builder<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field public static final STRING_SET:Lredis/clients/jedis/Builder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lredis/clients/jedis/Builder<",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field public static final STRING_ZSET:Lredis/clients/jedis/Builder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lredis/clients/jedis/Builder<",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field public static final TUPLE_ZSET:Lredis/clients/jedis/Builder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lredis/clients/jedis/Builder<",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;>;"
        }
    .end annotation
.end field

.field public static final TUPLE_ZSET_BINARY:Lredis/clients/jedis/Builder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lredis/clients/jedis/Builder<",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 17
    new-instance v0, Lredis/clients/jedis/BuilderFactory$1;

    invoke-direct {v0}, Lredis/clients/jedis/BuilderFactory$1;-><init>()V

    sput-object v0, Lredis/clients/jedis/BuilderFactory;->DOUBLE:Lredis/clients/jedis/Builder;

    .line 27
    new-instance v0, Lredis/clients/jedis/BuilderFactory$2;

    invoke-direct {v0}, Lredis/clients/jedis/BuilderFactory$2;-><init>()V

    sput-object v0, Lredis/clients/jedis/BuilderFactory;->BOOLEAN:Lredis/clients/jedis/Builder;

    .line 36
    new-instance v0, Lredis/clients/jedis/BuilderFactory$3;

    invoke-direct {v0}, Lredis/clients/jedis/BuilderFactory$3;-><init>()V

    sput-object v0, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY:Lredis/clients/jedis/Builder;

    .line 46
    new-instance v0, Lredis/clients/jedis/BuilderFactory$4;

    invoke-direct {v0}, Lredis/clients/jedis/BuilderFactory$4;-><init>()V

    sput-object v0, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    .line 56
    new-instance v0, Lredis/clients/jedis/BuilderFactory$5;

    invoke-direct {v0}, Lredis/clients/jedis/BuilderFactory$5;-><init>()V

    sput-object v0, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    .line 66
    new-instance v0, Lredis/clients/jedis/BuilderFactory$6;

    invoke-direct {v0}, Lredis/clients/jedis/BuilderFactory$6;-><init>()V

    sput-object v0, Lredis/clients/jedis/BuilderFactory;->STRING_LIST:Lredis/clients/jedis/Builder;

    .line 89
    new-instance v0, Lredis/clients/jedis/BuilderFactory$7;

    invoke-direct {v0}, Lredis/clients/jedis/BuilderFactory$7;-><init>()V

    sput-object v0, Lredis/clients/jedis/BuilderFactory;->STRING_MAP:Lredis/clients/jedis/Builder;

    .line 108
    new-instance v0, Lredis/clients/jedis/BuilderFactory$8;

    invoke-direct {v0}, Lredis/clients/jedis/BuilderFactory$8;-><init>()V

    sput-object v0, Lredis/clients/jedis/BuilderFactory;->PUBSUB_NUMSUB_MAP:Lredis/clients/jedis/Builder;

    .line 128
    new-instance v0, Lredis/clients/jedis/BuilderFactory$9;

    invoke-direct {v0}, Lredis/clients/jedis/BuilderFactory$9;-><init>()V

    sput-object v0, Lredis/clients/jedis/BuilderFactory;->STRING_SET:Lredis/clients/jedis/Builder;

    .line 152
    new-instance v0, Lredis/clients/jedis/BuilderFactory$10;

    invoke-direct {v0}, Lredis/clients/jedis/BuilderFactory$10;-><init>()V

    sput-object v0, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY_LIST:Lredis/clients/jedis/Builder;

    .line 168
    new-instance v0, Lredis/clients/jedis/BuilderFactory$11;

    invoke-direct {v0}, Lredis/clients/jedis/BuilderFactory$11;-><init>()V

    sput-object v0, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY_ZSET:Lredis/clients/jedis/Builder;

    .line 190
    new-instance v0, Lredis/clients/jedis/BuilderFactory$12;

    invoke-direct {v0}, Lredis/clients/jedis/BuilderFactory$12;-><init>()V

    sput-object v0, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY_MAP:Lredis/clients/jedis/Builder;

    .line 209
    new-instance v0, Lredis/clients/jedis/BuilderFactory$13;

    invoke-direct {v0}, Lredis/clients/jedis/BuilderFactory$13;-><init>()V

    sput-object v0, Lredis/clients/jedis/BuilderFactory;->STRING_ZSET:Lredis/clients/jedis/Builder;

    .line 233
    new-instance v0, Lredis/clients/jedis/BuilderFactory$14;

    invoke-direct {v0}, Lredis/clients/jedis/BuilderFactory$14;-><init>()V

    sput-object v0, Lredis/clients/jedis/BuilderFactory;->TUPLE_ZSET:Lredis/clients/jedis/Builder;

    .line 255
    new-instance v0, Lredis/clients/jedis/BuilderFactory$15;

    invoke-direct {v0}, Lredis/clients/jedis/BuilderFactory$15;-><init>()V

    sput-object v0, Lredis/clients/jedis/BuilderFactory;->TUPLE_ZSET_BINARY:Lredis/clients/jedis/Builder;

    .line 277
    new-instance v0, Lredis/clients/jedis/BuilderFactory$16;

    invoke-direct {v0}, Lredis/clients/jedis/BuilderFactory$16;-><init>()V

    sput-object v0, Lredis/clients/jedis/BuilderFactory;->EVAL_RESULT:Lredis/clients/jedis/Builder;

    .line 306
    new-instance v0, Lredis/clients/jedis/BuilderFactory$17;

    invoke-direct {v0}, Lredis/clients/jedis/BuilderFactory$17;-><init>()V

    sput-object v0, Lredis/clients/jedis/BuilderFactory;->EVAL_BINARY_RESULT:Lredis/clients/jedis/Builder;

    .line 333
    new-instance v0, Lredis/clients/jedis/BuilderFactory$18;

    invoke-direct {v0}, Lredis/clients/jedis/BuilderFactory$18;-><init>()V

    sput-object v0, Lredis/clients/jedis/BuilderFactory;->GEO_COORDINATE_LIST:Lredis/clients/jedis/Builder;

    .line 363
    new-instance v0, Lredis/clients/jedis/BuilderFactory$19;

    invoke-direct {v0}, Lredis/clients/jedis/BuilderFactory$19;-><init>()V

    sput-object v0, Lredis/clients/jedis/BuilderFactory;->GEORADIUS_WITH_PARAMS_RESULT:Lredis/clients/jedis/Builder;

    .line 421
    new-instance v0, Lredis/clients/jedis/BuilderFactory$20;

    invoke-direct {v0}, Lredis/clients/jedis/BuilderFactory$20;-><init>()V

    sput-object v0, Lredis/clients/jedis/BuilderFactory;->LONG_LIST:Lredis/clients/jedis/Builder;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 437
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 438
    new-instance v0, Ljava/lang/InstantiationError;

    const-string v1, "Must not instantiate this class"

    invoke-direct {v0, v1}, Ljava/lang/InstantiationError;-><init>(Ljava/lang/String;)V

    throw v0
.end method
