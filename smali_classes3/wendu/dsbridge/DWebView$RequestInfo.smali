.class Lwendu/dsbridge/DWebView$RequestInfo;
.super Ljava/lang/Object;
.source "DWebView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lwendu/dsbridge/DWebView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "RequestInfo"
.end annotation


# instance fields
.field headers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lwendu/dsbridge/DWebView;

.field url:Ljava/lang/String;


# direct methods
.method constructor <init>(Lwendu/dsbridge/DWebView;Ljava/lang/String;Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 133
    iput-object p1, p0, Lwendu/dsbridge/DWebView$RequestInfo;->this$0:Lwendu/dsbridge/DWebView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 134
    iput-object p2, p0, Lwendu/dsbridge/DWebView$RequestInfo;->url:Ljava/lang/String;

    .line 135
    iput-object p3, p0, Lwendu/dsbridge/DWebView$RequestInfo;->headers:Ljava/util/Map;

    return-void
.end method
