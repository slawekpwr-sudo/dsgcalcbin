.class public interface abstract Lcom/youdao/sdk/chdict/other/i$a;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/youdao/sdk/chdict/other/i;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# static fields
.field public static final a:Lcom/youdao/sdk/chdict/other/i$a;

.field public static final b:Lcom/youdao/sdk/chdict/other/i$a;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 122
    new-instance v0, Lcom/youdao/sdk/chdict/other/j;

    invoke-direct {v0}, Lcom/youdao/sdk/chdict/other/j;-><init>()V

    sput-object v0, Lcom/youdao/sdk/chdict/other/i$a;->a:Lcom/youdao/sdk/chdict/other/i$a;

    .line 129
    new-instance v0, Lcom/youdao/sdk/chdict/other/k;

    invoke-direct {v0}, Lcom/youdao/sdk/chdict/other/k;-><init>()V

    sput-object v0, Lcom/youdao/sdk/chdict/other/i$a;->b:Lcom/youdao/sdk/chdict/other/i$a;

    return-void
.end method


# virtual methods
.method public abstract a(Ljava/lang/String;)Ljava/lang/String;
.end method
