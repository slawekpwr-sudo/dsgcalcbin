.class public Lcom/youdao/dict/parser/YDLocalDictEntity$a;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/youdao/dict/parser/YDLocalDictEntity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public a:I

.field public b:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/lang/String;)V
    .locals 0

    .line 274
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 275
    iput p1, p0, Lcom/youdao/dict/parser/YDLocalDictEntity$a;->a:I

    .line 276
    iput-object p2, p0, Lcom/youdao/dict/parser/YDLocalDictEntity$a;->b:Ljava/lang/String;

    return-void
.end method
