.class public Lcom/umeng/union/internal/g0$c;
.super Ljava/lang/Object;
.source "UMAdFloatingIconManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/union/internal/g0;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# static fields
.field private static final a:Lcom/umeng/union/internal/g0;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lcom/umeng/union/internal/g0;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/umeng/union/internal/g0;-><init>(Lcom/umeng/union/internal/g0$a;)V

    sput-object v0, Lcom/umeng/union/internal/g0$c;->a:Lcom/umeng/union/internal/g0;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic a()Lcom/umeng/union/internal/g0;
    .locals 1

    .line 1
    sget-object v0, Lcom/umeng/union/internal/g0$c;->a:Lcom/umeng/union/internal/g0;

    return-object v0
.end method
