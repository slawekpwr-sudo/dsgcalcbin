.class public Lcom/youdao/sdk/chdict/other/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field public static final Cols:Ljava/lang/String; = "key,val"


# instance fields
.field private key:Ljava/lang/String;

.field private val:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lcom/youdao/sdk/chdict/other/h;->key:Ljava/lang/String;

    .line 20
    iput-object p2, p0, Lcom/youdao/sdk/chdict/other/h;->val:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getKey()Ljava/lang/String;
    .locals 1

    .line 24
    iget-object v0, p0, Lcom/youdao/sdk/chdict/other/h;->key:Ljava/lang/String;

    return-object v0
.end method

.method public getVal()Ljava/lang/String;
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/youdao/sdk/chdict/other/h;->val:Ljava/lang/String;

    return-object v0
.end method

.method public setKey(Ljava/lang/String;)V
    .locals 0

    .line 28
    iput-object p1, p0, Lcom/youdao/sdk/chdict/other/h;->key:Ljava/lang/String;

    return-void
.end method

.method public setVal(Ljava/lang/String;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lcom/youdao/sdk/chdict/other/h;->val:Ljava/lang/String;

    return-void
.end method
