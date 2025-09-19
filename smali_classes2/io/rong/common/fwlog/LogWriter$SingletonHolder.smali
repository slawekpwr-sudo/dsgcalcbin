.class Lio/rong/common/fwlog/LogWriter$SingletonHolder;
.super Ljava/lang/Object;
.source "LogWriter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/common/fwlog/LogWriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SingletonHolder"
.end annotation


# static fields
.field public static instance:Lio/rong/common/fwlog/LogWriter;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 25
    new-instance v0, Lio/rong/common/fwlog/LogWriter;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lio/rong/common/fwlog/LogWriter;-><init>(Lio/rong/common/fwlog/LogWriter$1;)V

    sput-object v0, Lio/rong/common/fwlog/LogWriter$SingletonHolder;->instance:Lio/rong/common/fwlog/LogWriter;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
