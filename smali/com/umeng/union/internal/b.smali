.class public Lcom/umeng/union/internal/b;
.super Ljava/lang/Object;
.source "UMAdConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/umeng/union/internal/b$b;
    }
.end annotation


# instance fields
.field private a:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/umeng/union/internal/b$a;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/umeng/union/internal/b;-><init>()V

    return-void
.end method

.method public static synthetic a(Lcom/umeng/union/internal/b;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/b;->a:Ljava/lang/String;

    return-object p1
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .locals 1

    .line 2
    iget-object v0, p0, Lcom/umeng/union/internal/b;->a:Ljava/lang/String;

    return-object v0
.end method
