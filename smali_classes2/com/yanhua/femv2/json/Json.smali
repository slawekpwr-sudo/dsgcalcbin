.class public abstract Lcom/yanhua/femv2/json/Json;
.super Ljava/lang/Object;
.source "Json.java"


# static fields
.field private static json:Lcom/yanhua/femv2/json/Json;


# direct methods
.method constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static get()Lcom/yanhua/femv2/json/Json;
    .locals 1

    .line 18
    sget-object v0, Lcom/yanhua/femv2/json/Json;->json:Lcom/yanhua/femv2/json/Json;

    if-nez v0, :cond_0

    .line 20
    new-instance v0, Lcom/yanhua/femv2/json/GsonImpl;

    invoke-direct {v0}, Lcom/yanhua/femv2/json/GsonImpl;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/json/Json;->json:Lcom/yanhua/femv2/json/Json;

    .line 22
    :cond_0
    sget-object v0, Lcom/yanhua/femv2/json/Json;->json:Lcom/yanhua/femv2/json/Json;

    return-object v0
.end method


# virtual methods
.method public abstract toJson(Ljava/lang/Object;)Ljava/lang/String;
.end method

.method public abstract toObject(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation
.end method
